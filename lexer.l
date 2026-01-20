%{
    #include <stdio.h>
    #include <stdlib.h>
    #include <string.h>
    #include "parser.tab.h"

    extern FILE *yyin;
%}

%%
"#include"                          { return INCLUDE; }
"<iostream>"                        { return HEADER_STREAM; }
"<vector>"                          { return HEADER_VECTOR; }
"<string>"                          { return HEADER_STRING; }
"using namespace std;"              { return NAMESPACE; }
"int"                               { return INT; }
"bool"                              { return BOOL; }
"double"                            { return DOUBLE; }
"true"                              { return TRUE; }
"false"                             { return FALSE; }
"main"                              { return MAIN; }
"for"                               { return FOR; }
"while"                             { return WHILE; }
"if"                                { return IF; }
"else"                              { return ELSE; }
"return"                            { return RETURN; }
"cout"                              { return COUT; }
"cin"                               { return CIN; }
"break"                             { return BREAK; }
"<<"                                { return STREAM_OUT; }
">>"                                { return STREAM_IN; }
"endl"                              { return ENDL; }

[0-9]+                              { yylval.num = atoi(yytext); return NUMBER; }
\"([^\\\"]|\\.)*\"                  { yylval.str = strdup(yytext); return STRING_LITERAL; }

"("                                 { return LPAREN; }
")"                                 { return RPAREN; }
"{"                                 { return LBRACE; }
"}"                                 { return RBRACE; }
";"                                 { return SEMICOLON; }
","                                 { return COMMA; }

"=="                                { return EQ; }
"!="                                { return NEQ; }
"<="                                { return LEQ; }
">="                                { return GEQ; }
"="                                 { return ASSIGN; }
"<"                                 { return LOWER; }
">"                                 { return HIGHER; }
"+"                                 { return PLUS; }
"%"                                 { return MOD; }
"*"                                 { return MULTIPLY; }
"/"                                 { return DIVIDE; }

[a-zA-Z_][a-zA-Z0-9_]*              { yylval.str = strdup(yytext); return IDENTIFIER; }
[ \t\r\n]+                          { /* пропускаем пробелы */ }
.                                   { /* игнорируем прочие символы */ }
%%
int yywrap() {
    return 1;
}
