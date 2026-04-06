function MathsEngine()
    % MathsEngine: A continuous execution loop for high-level calculations.
    % Supports Addition (+), Subtraction (-), Multiplication (*), Division (/),
    % Exponents (^), and Modulo (using the mod() function).
    
    clc;
    fprintf('=== Maths Engine Initialized ===\n');
    fprintf('Enter your calculation. Type "exit" to shut down the engine.\n');
    fprintf('Note: Use mod(a,b) instead of %% for remainders.\n\n');
    
    while true
        % 1. Lexical Input: Grab the raw string from the user
        raw_input = input('Maths> ', 's');
        
        % Check for termination command
        if strcmpi(raw_input, 'exit')
            fprintf('Shutting down engine...\n');
            break;
        end
        
        % Skip empty inputs
        if isempty(trim(raw_input))
            continue;
        end
        
        % 2. Parsing and Execution
        try
            % Evaluate the string as a mathematical command
            result = eval(raw_input);
            
            % 3. Output Generation: Format exactly as requested
            fprintf('%s = %g R;\n\n', raw_input, result);
            
        catch
            % Catch syntax errors (like using % instead of mod) to prevent crashes
            fprintf('Execution Error: Invalid syntax detected.\n');
            fprintf('Did you use %% instead of mod(a,b)? Try again.\n\n');
        end
    end
end

% Helper function to trim whitespace (if older MATLAB version doesn't support strtrim directly)
function out = trim(str)
    out = regexprep(str, '^\s+|\s+$', '');
end
