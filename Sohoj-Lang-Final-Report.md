# Sohoj Lang Final Project Report

*A Banglish language built with Flex, Bison, and C*

| Field | Details |
|---|---|
| Student | Ajoy Saha |
| Student ID | 2207037 |
| Course | Compiler Design Laboratory |
| Tools | Flex, Bison, C |

## A Language and implementation

Flex uses regular expressions to recognize keywords, identifiers, numbers, and text literals. It skips whitespace and comments and sends tokens and values to Bison through `yylex()` and `yylval`.

Bison grammar actions calculate results directly. In the addition rule, `$1` and `$3` are the operands and `$$` receives their sum. Variables are single letters `a` to `z`; `sym` stores their values and `visited` marks which are declared. Errors include duplicate declarations, undeclared variables, division or remainder by zero, and syntax errors. After a syntax error, the parser skips to the next `;` and continues. Every statement prints a detection line, such as `VARIABLE DECLARATION: m = 7`, `IF DETECTED`, or `CASE DETECTED`, before its result.

| Sohoj syntax | Behavior |
|---|---|
| `dhori`, `=`, `post` | Declares a number, assigns a value, or prints one number or text literal |
| `+ - * / %`, comparisons, `ar ba na` | Evaluates numeric expressions and logic |
| `jodi`, `nah jodi`, `nah` | Prints the result of the first matching branch |
| `mood`, `idk` | Prints the first matching case or the optional default |
| `ghuro` | Repeats a single print for each step in an inclusive range |
| `cholbe` | Reports that the while loop was detected |
| `kaj`, `neo`, function calls | Recognizes declarations and calls |

Conditional and loop bodies each contain one `post`. Numeric body expressions are calculated during parsing. Function declarations use a single return expression and appear before `scene`. Calls report recognition without running the function.

## B Build and demonstration

```sh
bison -d sohoj.y
flex sohoj.l
gcc sohoj.tab.c lex.yy.c -o sohoj
./sohoj
```

The demo reads `input.txt` and writes its results to `output.txt`.

```text
kaj jog(a, b) { neo a + b; }

scene
    dhori m = 7;
    m = m + 1;
    post m * 2;
    jodi (m soman 8) { post "Exactly eight"; }
    mood (m) {
        8: { post "Matched eight"; }
        idk: { post "No match"; }
    }
    ghuro (i = 1 theke 3) { post "Counting"; }
    cholbe (m beshi 0) { post "While body"; }
    jog(m, 2);
tata
```

The demo prints `16`, selects the matching branch and case, and prints `Counting` three times. It reports each declaration, assignment, output, branch, case, loop, function declaration, and call.

### Error demonstration

```sh
cp examples/simple-errors.sohoj input.txt
./sohoj
```

The error demo reports duplicate declaration, undeclared variables, a syntax error (after which parsing continues), and division by zero.
