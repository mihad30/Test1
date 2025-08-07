%option noyywrap

%{
//Roll Number: 1703xxx
//
%}
letter [a-zA-Z]
digit [0-9]

%%
"int"       {printf("%s -> KEYWORD\n", yytext);}
"main"      {printf("%s -> KEYWORD\n", yytext);}
"for"       {printf("%s -> KEYWORD\n", yytext);}
"if"        {printf("%s -> KEYWORD\n", yytext);}
"printf"    {printf("%s -> KEYWORD\n", yytext);}
"return"    {printf("%s -> KEYWORD\n", yytext);}
"break"     {printf("%s -> KEYWORD\n", yytext);}

"("         {printf("%s -> LP\n", yytext);}
")"         {printf("%s -> RP\n", yytext);}
"{"         {printf("%s -> LB\n", yytext);}
"}"         {printf("%s -> RB\n", yytext);}
";"         {printf("%s -> SEMI\n", yytext);}
","         {printf("%s -> COMMA\n", yytext);}

"<="        {printf("%s -> RELATIONAL_OP\n", yytext);}
"++"        {printf("%s -> INCREMENT\n", yytext);}
">"         {printf("%s -> RELATIONAL_OP\n", yytext);}
"="         {printf("%s -> ASSIGN\n", yytext);}
"+="        {printf("%s -> COMPOUND_ASSIGN\n", yytext);}
"+"         {printf("%s -> ADD\n", yytext);}
"-"         {printf("%s -> SUB\n", yytext);}
"%"         {printf("%s -> MOD\n", yytext);}
"/"         {printf("%s -> DIV\n", yytext);}
"=="        {printf("%s -> EQUALITY\n", yytext);}
"!="        {printf("%s -> NOT_EQUAL\n", yytext);}

{digit}+"."?{digit}*([eE][+-]?{digit}+)? {printf("%s -> NUMBER\n", yytext);}
[+-]?{digit}+"."?{digit}*([eE][+-]?{digit}+)? {printf("%s -> NUMBER\n", yytext);}

'[^']'      {printf("%s -> CHAR_LITERAL\n", yytext);}
\"[^\"]*\"  {printf("%s -> STRING_LITERAL\n", yytext);}

\/\/.*      {printf("%s -> COMMENT\n", yytext);}

({letter})({letter}|{digit})* {printf("%s -> ID\n", yytext);}

[ \t\r\n]+  {}
.           {printf("Unknown character: %s\n", yytext);}
%%

int main()
{
  yylex();
  return 0;
}