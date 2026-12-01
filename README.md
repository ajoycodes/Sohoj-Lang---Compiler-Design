# Sohoj Lang

Flex recognizes tokens. Bison grammar actions perform calculations using a single numeric type and two arrays (`sym` and `visited`) indexed by the variable letter.

## Build and run

```sh
bison -d sohoj.y
flex sohoj.l
gcc sohoj.tab.c lex.yy.c -o sohoj
./sohoj
cp examples/simple-errors.sohoj input.txt
./sohoj
```

The program reads `input.txt` and writes the results to `output.txt`.

## Features

- `dhori` declares a single-letter variable (`a` to `z`). Assignments use `=`. Duplicate declarations and undeclared variables report line numbers.
- Expressions support `+ - * / %`, unary minus, word comparisons, and `ar`, `ba`, and `na`. Zero is false and nonzero is true. Both operands are evaluated. Remainder truncates its operands to whole numbers.
- `post` prints one number or text literal.
- `jodi`, `nah jodi`, and `nah` select one print. `mood` selects the first matching numeric case or the optional `idk` default.
- The body of each conditional case or loop contains one `post`. A numeric body expression is calculated during parsing, before selection or repetition.
- `ghuro` counts upward and prints the same calculated body once per iteration. Standalone `cholbe` prints a detection message.
- `kaj name(params) { neo expression; }` and calls such as `name(1, 2);` print detection messages. Put declarations before `scene`. Calls report recognition without evaluating function bodies.
- Every statement prints a detection line: `VARIABLE DECLARATION`, `ASSIGNMENT`, `OUTPUT`, `IF DETECTED`, `ELSE IF DETECTED`, `ELSE DETECTED`, `SWITCH DETECTED`, `CASE DETECTED`, and `DEFAULT CASE DETECTED`.
- After a syntax error, the parser reports the line, skips to the next `;`, and continues with the next statement.
