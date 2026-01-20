/* A Bison parser, made by GNU Bison 2.3.  */

/* Skeleton interface for Bison's Yacc-like parsers in C

   Copyright (C) 1984, 1989, 1990, 2000, 2001, 2002, 2003, 2004, 2005, 2006
   Free Software Foundation, Inc.

   This program is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 2, or (at your option)
   any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program; if not, write to the Free Software
   Foundation, Inc., 51 Franklin Street, Fifth Floor,
   Boston, MA 02110-1301, USA.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* Tokens.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
   /* Put the tokens into the symbol table, so that GDB and other debuggers
      know about them.  */
   enum yytokentype {
     MINUS = 258,
     PLUS = 259,
     MOD = 260,
     DIVIDE = 261,
     MULTIPLY = 262,
     INCLUDE = 263,
     HEADER_STREAM = 264,
     HEADER_VECTOR = 265,
     HEADER_STRING = 266,
     NAMESPACE = 267,
     MAIN = 268,
     STREAM_OUT = 269,
     STREAM_IN = 270,
     ENDL = 271,
     INT = 272,
     BOOL = 273,
     DOUBLE = 274,
     TRUE = 275,
     FALSE = 276,
     FOR = 277,
     WHILE = 278,
     IF = 279,
     ELSE = 280,
     RETURN = 281,
     COUT = 282,
     CIN = 283,
     BREAK = 284,
     LPAREN = 285,
     RPAREN = 286,
     LBRACE = 287,
     RBRACE = 288,
     SEMICOLON = 289,
     COMMA = 290,
     ASSIGN = 291,
     LOWER = 292,
     HIGHER = 293,
     EQ = 294,
     LEQ = 295,
     GEQ = 296,
     NEQ = 297,
     IDENTIFIER = 298,
     NUMBER = 299,
     STRING_LITERAL = 300
   };
#endif
/* Tokens.  */
#define MINUS 258
#define PLUS 259
#define MOD 260
#define DIVIDE 261
#define MULTIPLY 262
#define INCLUDE 263
#define HEADER_STREAM 264
#define HEADER_VECTOR 265
#define HEADER_STRING 266
#define NAMESPACE 267
#define MAIN 268
#define STREAM_OUT 269
#define STREAM_IN 270
#define ENDL 271
#define INT 272
#define BOOL 273
#define DOUBLE 274
#define TRUE 275
#define FALSE 276
#define FOR 277
#define WHILE 278
#define IF 279
#define ELSE 280
#define RETURN 281
#define COUT 282
#define CIN 283
#define BREAK 284
#define LPAREN 285
#define RPAREN 286
#define LBRACE 287
#define RBRACE 288
#define SEMICOLON 289
#define COMMA 290
#define ASSIGN 291
#define LOWER 292
#define HIGHER 293
#define EQ 294
#define LEQ 295
#define GEQ 296
#define NEQ 297
#define IDENTIFIER 298
#define NUMBER 299
#define STRING_LITERAL 300




#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef union YYSTYPE
#line 41 "parser.y"
{
    char* str;
    int num;
}
/* Line 1529 of yacc.c.  */
#line 144 "parser.tab.h"
	YYSTYPE;
# define yystype YYSTYPE /* obsolescent; will be withdrawn */
# define YYSTYPE_IS_DECLARED 1
# define YYSTYPE_IS_TRIVIAL 1
#endif

extern YYSTYPE yylval;

