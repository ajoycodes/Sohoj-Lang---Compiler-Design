%{
#include <stdio.h>
#include <stdlib.h>
#include "sohoj.tab.h"
void yyerror(const char *message);
%}

%option noyywrap yylineno
%x COMMENT

%%

[ \t\r\n]+      { }
"btw".*         { }

"ps"            { BEGIN(COMMENT); }
<COMMENT>"ps"   { BEGIN(INITIAL); }
<COMMENT>[a-zA-Z0-9_]+  { }
<COMMENT>.|\n   { }

"scene"         { return SCENE; }
"tata"          { return TATA; }
"dhori"         { return DHORI; }
"post"          { return POST; }
"jodi"          { return JODI; }
"nah"           { return NAH; }
"ghuro"         { return GHURO; }
"theke"         { return THEKE; }
"cholbe"        { return CHOLBE; }
"mood"          { return MOOD; }
"idk"           { return IDK; }
"kaj"           { return KAJ; }
"neo"           { return NEO; }
"ar"            { return AR; }
"ba"            { return BA; }
"na"            { return NA; }
"soman"         { return SOMAN; }
"osoman"        { return OSOMAN; }
"kom"           { return KOM; }
"beshi"         { return BESHI; }
"borojor"       { return BOROJOR; }
"ontoto"        { return ONTOTO; }

[0-9]+"."[0-9]+ { yylval.value = atof(yytext); return NUMBER; }
[0-9]+          { yylval.value = atof(yytext); return NUMBER; }

[a-z]           { yylval.index = yytext[0] - 'a'; return VAR; }

[a-zA-Z_][a-zA-Z0-9_]+  {
                    int i;
                    for (i = 0; yytext[i] && i < 99; i++) yylval.str[i] = yytext[i];
                    yylval.str[i] = '\0';
                    return ID;
                }

\"[^"\n]*\"     {
                    int i;
                    for (i = 1; yytext[i] != '"' && i < 100; i++) yylval.str[i - 1] = yytext[i];
                    yylval.str[i - 1] = '\0';
                    return STRING;
                }

[+\-*/%=;(),{}:] { return yytext[0]; }

.               { yyerror("unknown character"); }

%%
