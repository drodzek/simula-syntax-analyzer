%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "simula.tab.h"

#define MAX_STR_LEN 100

int process_token(const char *text, const char *TokenType,
                  const char *TokenVal, const int TokenID); 

int str_beg = 0;  /* start line of a string */
int comm_beg = 0; /* start line of a comment */
%}
 /* unsigned integer constant (with an optional radix) */
uint	[0-9]+|(2|4|8|16)[Rr][0-9A-Fa-f]+
  
%option yylineno

/* declaration of start constions */

%x END_COMMENT DIRECT_COMMENT STRING
%%

 /* removal of white spaces */
[ \t\b\n]+ ;

 /* detection of keywords */
(?i:ACTIVATE)     return process_token(yytext, "KW_ACTIVATE", "", KW_ACTIVATE);
(?i:AFTER)        return process_token(yytext, "KW_AFTER", "", KW_AFTER);
(?i:AND)          return process_token(yytext, "KW_AND", "", KW_AND);
(?i:ARRAY)        return process_token(yytext, "KW_ARRAY", "", KW_ARRAY);
(?i:AT)           return process_token(yytext, "KW_AT", "", KW_AT);
(?i:BEFORE)       return process_token(yytext, "KW_BEFORE", "", KW_BEFORE);
(?i:BEGIN)        return process_token(yytext, "KW_BEGIN", "", KW_BEGIN);
(?i:BOOLEAN)      return process_token(yytext, "KW_BOOLEAN", "", KW_BOOLEAN);
(?i:CHARACTER)    return process_token(yytext, "KW_CHARACTER", "", KW_CHARACTER);
(?i:CLASS)        return process_token(yytext, "KW_CLASS", "", KW_CLASS);
(?i:DELAY)        return process_token(yytext, "KW_DELAY", "", KW_DELAY);
(?i:DO)           return process_token(yytext, "KW_DO", "", KW_DO);
(?i:ELSE)         return process_token(yytext, "KW_ELSE", "", KW_ELSE);
(?i:END)          return process_token(yytext, "KW_END", "", KW_END);
(?i:EQ)           return process_token(yytext, "KW_EQ", "", KW_EQ);
(?i:EQV)          return process_token(yytext, "KW_EQV", "", KW_EQV);
(?i:EXTERNAL)     return process_token(yytext, "KW_EXTERNAL", "", KW_EXTERNAL);
(?i:FALSE)        return process_token(yytext, "KW_FALSE", "", KW_FALSE);
(?i:FOR)          return process_token(yytext, "KW_FOR", "", KW_FOR);
(?i:GE)           return process_token(yytext, "KW_GE", "", KW_GE);
(?i:GO)           return process_token(yytext, "KW_GO", "", KW_GO);
(?i:GOTO)         return process_token(yytext, "KW_GOTO", "", KW_GOTO);
(?i:GT)           return process_token(yytext, "KW_GT", "", KW_GT);
(?i:HIDDEN)       return process_token(yytext, "KW_HIDDEN", "", KW_HIDDEN);
(?i:IF)           return process_token(yytext, "KW_IF", "", KW_IF);
(?i:IMP)          return process_token(yytext, "KW_IMP", "", KW_IMP);
(?i:IN)           return process_token(yytext, "KW_IN", "", KW_IN);
(?i:INNER)        return process_token(yytext, "KW_INNER", "", KW_INNER);
(?i:INSPECT)      return process_token(yytext, "KW_INSPECT", "", KW_INSPECT);
(?i:INTEGER)      return process_token(yytext, "KW_INTEGER", "", KW_INTEGER);
(?i:IS)           return process_token(yytext, "KW_IS", "", KW_IS);
(?i:LABEL)        return process_token(yytext, "KW_LABEL", "", KW_LABEL);
(?i:LONG)         return process_token(yytext, "KW_LONG", "", KW_LONG);
(?i:LT)           return process_token(yytext, "KW_LT", "", KW_LT);
(?i:NAME)         return process_token(yytext, "KW_NAME", "", KW_NAME);
(?i:NE)           return process_token(yytext, "KW_NE", "", KW_NE);
(?i:NEW)          return process_token(yytext, "KW_NEW", "", KW_NEW);
(?i:NONE)         return process_token(yytext, "KW_NONE", "", KW_NONE);
(?i:NOT)          return process_token(yytext, "KW_NOT", "", KW_NOT);
(?i:NOTEXT)       return process_token(yytext, "KW_NOTEXT", "", KW_NOTEXT);
(?i:OR)           return process_token(yytext, "KW_OR", "", KW_OR);
(?i:OTHERWISE)    return process_token(yytext, "KW_OTHERWISE", "", KW_OTHERWISE);
(?i:PRIOR)        return process_token(yytext, "KW_PRIOR", "", KW_PRIOR);
(?i:PROCEDURE)    return process_token(yytext, "KW_PROCEDURE", "", KW_PROCEDURE);
(?i:PROTECTED)    return process_token(yytext, "KW_PROTECTED", "", KW_PROTECTED);
(?i:QUA)          return process_token(yytext, "KW_QUA", "", KW_QUA);
(?i:REACTIVATE)   return process_token(yytext, "KW_REACTIVATE", "", KW_REACTIVATE);
(?i:REAL)         return process_token(yytext, "KW_REAL", "", KW_REAL);
(?i:REF)          return process_token(yytext, "KW_REF", "", KW_REF);
(?i:SHORT)        return process_token(yytext, "KW_SHORT", "", KW_SHORT);
(?i:STEP)         return process_token(yytext, "KW_STEP", "", KW_STEP);
(?i:SWITCH)       return process_token(yytext, "KW_SWITCH", "", KW_SWITCH);
(?i:TEXT)         return process_token(yytext, "KW_TEXT", "", KW_TEXT);
(?i:THEN)         return process_token(yytext, "KW_THEN", "", KW_THEN);
(?i:THIS)         return process_token(yytext, "KW_THIS", "", KW_THIS);
(?i:TO)           return process_token(yytext, "KW_TO", "", KW_TO);
(?i:TRUE)         return process_token(yytext, "KW_TRUE", "", KW_TRUE);
(?i:UNTIL)        return process_token(yytext, "KW_UNTIL", "", KW_UNTIL);
(?i:VALUE)        return process_token(yytext, "KW_VALUE", "", KW_VALUE);
(?i:VIRTUAL)      return process_token(yytext, "KW_VIRTUAL", "", KW_VIRTUAL);
(?i:WHEN)         return process_token(yytext, "KW_WHEN", "", KW_WHEN);
(?i:WHILE)        return process_token(yytext, "KW_WHILE", "", KW_WHILE);


 /* Note that for KW_END you should do a bit more */
(?i:END)[^\n;]* {
    fprintf(stderr, "Error: unfinished ending comment opened in line %d\n", yylineno);
}

(?i:END)[^;\n]*";" {
    char end_word[4];
    strncpy(end_word, yytext, 3);
    end_word[3] = '\0';
    process_token(end_word, "KW_END", "", KW_END);
    return process_token(";", ";", "", ';');
}

 /* multicharacter operators */
":=" return process_token(yytext, "ASSIGN", "", ASSIGN);
":-" return process_token(yytext, "REF_ASSIGN", "", REF_ASSIGN);


 /* identifiers */
[A-Za-z]+ return process_token(yytext, "IDENT", yytext, IDENT);

 /* unsigned integer constant */
[0-9]+ return process_token(yytext, "KW_INTEGER", yytext, KW_INTEGER);

 /* unsigned real constant */
[0-9]\.[0-9]+ return process_token(yytext, "REAL_CONST", yytext, REAL_CONST);

 /* direct comments */
"!"[^;\n]* {
  fprintf(stderr, "Error: unfinished direct comment opened in line %d\n", yylineno);
}
"comment"[^;\n]* {
  fprintf(stderr, "Error: unfinished direct comment statement opened in line %d\n", yylineno);
}

"!"[^;\n]*";" ;
"comment"[^;\n]*";" ;

 /* strings */
 /* \"([^\"]|(\"\"))*\" return process_token(yytext, "TEXT_CONST", yytext, TEXT_CONST); */

\"  {
    BEGIN(STRING);
    yymore();
}
<STRING>\"\" { 
    yymore();
}
<STRING>[^\"]+ {
    yymore();
}
<STRING>\" {
    BEGIN(INITIAL);
    return process_token(yytext, "TEXT_CONST", yytext, TEXT_CONST);
}
    

 /* single character operators and punctuation */
'[^']' return process_token(yytext, "CHARACTER_CONST", yytext, CHARACTER_CONST);

[;:,.()] return process_token(yytext, yytext, "", yytext[0]);

%%

int process_token(const char *text, const char *TokenType,
                  const char *TokenVal, const int TokenID) {
  int l;
  switch (TokenID) {

  case INTEGER_CONST:
    yylval.i = atoi(text); break;

  case REAL_CONST:
    yylval.d = atof(text); break;

  case IDENT:
    strncpy(yylval.s, text, MAX_STR_LEN); break;

  case TEXT_CONST:
    l = strlen(text);
    strncpy(yylval.s, text + 1, l - 2 <= MAX_STR_LEN ? l - 2 : MAX_STR_LEN);
    /* replace double double quotes */
    for (int i = 0; yylval.s[i]; i++) {
      if (yylval.s[i] == '"') {
	if (yylval.s[i+1] == '"') {
	  memmove(yylval.s + i, yylval.s + i + 1, strlen(yylval.s + i));
	}
      }
    }
    printf("%-20.20s%-15s %s\n", text, TokenType, yylval.s);
    return TokenID;;

  case CHARACTER_CONST:
    yylval.i = text[1]; break;

  }
  printf("%-20.20s%-15s %s\n", text, TokenType, TokenVal);
  return TokenID;
}/*process_token*/


int yywrap(void) {
  /* This function is called when the end of the current input stream
     is detected */
  if (YY_START == DIRECT_COMMENT) {
    fprintf(stderr, "Unfinished comment started in line %d\n", comm_beg);
  }
  else if (YY_START == END_COMMENT) {
    fprintf(stderr, "Missing semicolon after END in line %d\n", comm_beg);
  }
  else if (YY_START == STRING) {
    fprintf(stderr, "Unfinished string opened in line %d\n", str_beg);
  }
  return 1;
}
