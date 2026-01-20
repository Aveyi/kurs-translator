%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>
    #include <stdarg.h>

    #define YYDEBUG 1

    int yylex();
    int yyerror(char *s);
    extern FILE *yyout;
    extern FILE *yyin;

    static int indent = 0;

    static char *fmt(const char *fmtstr, ...) {
        va_list ap;
        va_start(ap, fmtstr);
        int n = vsnprintf(NULL, 0, fmtstr, ap);
        va_end(ap);
        char *s = malloc(n + 1);
        va_start(ap, fmtstr);
        vsnprintf(s, n + 1, fmtstr, ap);
        va_end(ap);
        return s;
    }

    static void emit(const char *fmtstr, ...) {
        va_list ap;
        for (int i = 0; i < indent; ++i) fprintf(yyout, "    ");
        va_start(ap, fmtstr);
        vfprintf(yyout, fmtstr, ap);
        va_end(ap);
    }
%}

/* приоритеты для арифметики */
%left PLUS MINUS
%left MULTIPLY DIVIDE MOD

%union {
    char* str;
    int num;
}

%token INCLUDE HEADER_STREAM HEADER_VECTOR HEADER_STRING NAMESPACE
%token MAIN STREAM_OUT STREAM_IN ENDL
%token INT BOOL DOUBLE TRUE FALSE
%token FOR WHILE IF ELSE RETURN COUT CIN BREAK
%token LPAREN RPAREN LBRACE RBRACE SEMICOLON COMMA
%token ASSIGN
%token LOWER HIGHER EQ LEQ GEQ NEQ
%token <str> IDENTIFIER
%token <num> NUMBER
%token <str> STRING_LITERAL

%type <str> expr condition

%%

program:

    | program include
    | program namespace
    | program main
    ;

include:
      INCLUDE HEADER_STREAM
    | INCLUDE HEADER_VECTOR
    | INCLUDE HEADER_STRING
    ;

namespace:
      NAMESPACE
    ;

main:
    INT MAIN LPAREN RPAREN LBRACE
        { emit("def main():\n"); indent++; }
    stmts
    RBRACE
        { indent--; fprintf(yyout, "\nif __name__ == \"__main__\":\n    main()\n"); }
    ;

stmts:

    | stmts stmt
    ;

stmt:
      decl_stmt
    | assign_stmt
    | cout_stmt
    | cin_stmt
    | for_stmt
    | while_stmt
    | if_stmt
    | break_stmt
    | return_stmt
    | expr SEMICOLON        { /* просто выражение */ }
    ;

/* объявления */
decl_stmt:
      INT IDENTIFIER SEMICOLON
        { emit("%s = 0\n", $2); }
    | INT IDENTIFIER ASSIGN expr SEMICOLON
        { emit("%s = %s\n", $2, $4); }
    | BOOL IDENTIFIER ASSIGN expr SEMICOLON
        { emit("%s = %s\n", $2, $4); }
    ;

/* присваивания */
assign_stmt:
      IDENTIFIER ASSIGN expr SEMICOLON
        { emit("%s = %s\n", $1, $3); }
    | IDENTIFIER PLUS PLUS SEMICOLON
        { emit("%s += 1\n", $1); }
    | IDENTIFIER PLUS ASSIGN expr SEMICOLON
        { emit("%s += %s\n", $1, $4); }
    | IDENTIFIER MINUS ASSIGN expr SEMICOLON
        { emit("%s -= %s\n", $1, $4); }
    | IDENTIFIER MULTIPLY ASSIGN expr SEMICOLON
        { emit("%s *= %s\n", $1, $4); }
    | IDENTIFIER DIVIDE ASSIGN expr SEMICOLON
        { emit("%s /= %s\n", $1, $4); }
    ;

/* ввод */
cin_stmt:
      CIN STREAM_IN IDENTIFIER SEMICOLON
        { emit("%s = int(input())\n", $3); }
    ;

/* cout */
cout_stmt:
    COUT cout_parts SEMICOLON
;

cout_parts:
    cout_part
    | cout_parts cout_part
;

cout_part:
    STREAM_OUT expr   { emit("print(%s, end='')\n", $2); }
    | STREAM_OUT ENDL { emit("print()\n"); }
;

/* выражения с приоритетами */
expr:
      expr PLUS expr
        { $$ = fmt("(%s + %s)", $1, $3); }
    | expr MINUS expr
        { $$ = fmt("(%s - %s)", $1, $3); }
    | expr MULTIPLY expr
        { $$ = fmt("(%s * %s)", $1, $3); }
    | expr DIVIDE expr
        { $$ = fmt("(%s / %s)", $1, $3); }
    | expr MOD expr
        { $$ = fmt("(%s %% %s)", $1, $3); }
    | LPAREN DOUBLE RPAREN expr
        { $$ = fmt("float(%s)", $4); }
    | LPAREN expr RPAREN
        { $$ = $2; }
    | IDENTIFIER
        { $$ = strdup($1); }
    | NUMBER
        { $$ = fmt("%d", $1); }
    | TRUE
        { $$ = strdup("True"); }
    | FALSE
        { $$ = strdup("False"); }
    | STRING_LITERAL
        { $$ = strdup($1); }
    ;

/* for: три варианта: числовой верх, переменный верх, спец. случай i*i <= num */
for_stmt:
    /* for (int i = 1; i <= N; i++) */
    FOR LPAREN INT IDENTIFIER ASSIGN NUMBER SEMICOLON IDENTIFIER LEQ NUMBER SEMICOLON IDENTIFIER PLUS PLUS RPAREN LBRACE
        { emit("for %s in range(%d, %d+1):\n", $4, $6, $10); indent++; }
    stmts { indent--; } RBRACE
    |
    /* for (int i = 1; i <= rows; i++) */
    FOR LPAREN INT IDENTIFIER ASSIGN NUMBER SEMICOLON IDENTIFIER LEQ IDENTIFIER SEMICOLON IDENTIFIER PLUS PLUS RPAREN LBRACE
        { emit("for %s in range(%d, %s+1):\n", $4, $6, $10); indent++; }
    stmts { indent--; } RBRACE
    |
    /* for (int i = 2; i * i <= num; i++) */
    FOR LPAREN INT IDENTIFIER ASSIGN NUMBER SEMICOLON IDENTIFIER MULTIPLY IDENTIFIER LEQ IDENTIFIER SEMICOLON IDENTIFIER PLUS PLUS RPAREN LBRACE
        {
            if (strcmp($4, $8) == 0 && strcmp($4, $10) == 0) {
                emit("for %s in range(%d, int(%s**0.5) + 1):\n", $4, $6, $12);
            }
            indent++;
        }
    stmts { indent--; } RBRACE
    ;

/* while */
while_stmt:
    WHILE LPAREN condition RPAREN LBRACE
        { emit("while %s:\n", $3); indent++; }
    stmts { indent--; } RBRACE
    ;

if_stmt:
    IF LPAREN condition RPAREN LBRACE
        { emit("if %s:\n", $3); indent++; }
    stmts { indent--; } RBRACE else_chain
    ;

else_chain:

    | ELSE IF LPAREN condition RPAREN LBRACE
        { emit("elif %s:\n", $4); indent++; }
      stmts { indent--; } RBRACE else_chain
    | ELSE LBRACE
        { emit("else:\n"); indent++; }
      stmts { indent--; } RBRACE
    ;

/* break */
break_stmt:
    BREAK SEMICOLON
        { emit("break\n"); }
    ;

/* условия */
condition:
      expr EQ expr     { $$ = fmt("(%s == %s)", $1, $3); }
    | expr LOWER expr  { $$ = fmt("(%s < %s)", $1, $3); }
    | expr HIGHER expr { $$ = fmt("(%s > %s)", $1, $3); }
    | expr LEQ expr    { $$ = fmt("(%s <= %s)", $1, $3); }
    | expr GEQ expr    { $$ = fmt("(%s >= %s)", $1, $3); }
    | expr NEQ expr    { $$ = fmt("(%s != %s)", $1, $3); }
    | IDENTIFIER       { $$ = strdup($1); }
    | TRUE             { $$ = strdup("True"); }
    | FALSE            { $$ = strdup("False"); }
    ;

return_stmt:
      RETURN expr SEMICOLON
        { emit("return %s\n", $2); }
    | RETURN SEMICOLON
        { emit("return\n"); }
    ;

%%

int main(void) {
    yyout = fopen("./output.py","w");

    char fname[100];
    printf("\nEnter the name of input file:\n");
    scanf("%s", fname);

    FILE *pt = fopen(fname, "r");
    if (!pt) {
        printf("Cannot open file!\n");
        return -1;
    }
    yyin = pt;

    yydebug = 1;
    yyparse();

    fclose(pt);
    fclose(yyout);
    return 0;
}

int yyerror(char* s) {
    printf("ERROR: %s\n", s);
    return 0;
}