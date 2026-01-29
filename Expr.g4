grammar Expr;

expr
    : expr '^' expr                 
    | expr '*' expr                 
    | expr '/' expr                 
    | expr '+' expr                 
    | expr '-' expr                 
    | '(' expr ')'                 
    | NUMBER                        
    | VARIABLE                      
    ;

VARIABLE : [a-zA-Z]+ ;
NUMBER   : [0-9]+ ('.' [0-9]+)? ;
WS       : [ \t\r\n]+ -> skip ;
