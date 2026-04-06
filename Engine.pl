#!/usr/bin/perl
use strict;
use warnings;

print "=== Perl Maths Engine (High Speed) ===\n";
print "Enter your calculation. Type 'exit' to shut down.\n\n";

while (1) {
    print "Maths> ";
    my $input = <STDIN>;
    chomp $input;

    # Shut down command
    last if lc($input) eq 'exit';
    
    # Skip empty lines
    next if $input =~ /^\s*$/;

    # Auto-convert ^ to ** for Perl exponentiation so your exact string works
    my $eval_string = $input;
    $eval_string =~ s/\^/**/g;

    # Evaluate the mathematical string
    my $result = eval($eval_string);

    # Catch errors or print the result exactly in your format
    if ($@) {
        print "Execution Error: Check your syntax bro.\n\n";
    } else {
        print "$input = $result R;\n\n";
    }
}
