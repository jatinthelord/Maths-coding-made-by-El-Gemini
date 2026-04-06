#!/usr/bin/perl
use strict;
use warnings;
use IO::Socket::INET;

# Set the port for your server
my $port = 8989;

# Create the listening socket
my $socket = new IO::Socket::INET (
    LocalHost => '0.0.0.0',
    LocalPort => $port,
    Proto => 'tcp',
    Listen => 5,
    Reuse => 1
);

die "Could not create socket: $!\n" unless $socket;

print "=== Perl Server Engine Active on Port $port ===\n";

while(1) {
    # Wait for a client connection
    my $client_socket = $socket->accept();
    
    # Handle the request
    while (<$client_socket>) {
        my $input = $_;
        $input =~ s/^\s+|\s+$//g; # Trim whitespace
        
        last if $input eq 'exit';

        # --- SECURITY & LOGIC LAYER ---
        # Only allow: numbers, +, -, *, /, %, ^, (, ), and .
        if ($input =~ /^[\d\+\-\*\/\%\^\(\)\.\s]+$/) {
            
            # Convert ^ to ** for Perl's power operator
            my $eval_string = $input;
            $eval_string =~ s/\^/**/g;

            my $result = eval($eval_string);
            
            if ($@) {
                print $client_socket "Error: Calculation failed R;\n";
            } else {
                print $client_socket "$input = $result R;\n";
            }
        } else {
            print $client_socket "Error: Unauthorized characters detected R;\n";
        }
    }
    close $client_socket;
}

$socket->close();
