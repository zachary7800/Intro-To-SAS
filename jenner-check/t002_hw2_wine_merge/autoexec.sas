/* cap input rows for the captured run */
options obs=100;

/* stand-in for the course's STATS725.winea / STATS725.wineb tables */
libname STATS725 '.';
data STATS725.winea;
input id $ taster $ appearance $ aroma $ taste $ aftertaste $;
datalines;
w1 25F 3 4 2 3
w2 31M 2 3 4 1
w3 47F 4 4 3 2
w4 52M 1 2 9 3
w5 29F 3 3 3 3
w6 38M 2 4 1 4
;
run;
data STATS725.wineb;
input id $ appearance $ aroma $ taste $ aftertaste $;
datalines;
w1 2 3 2 2
w2 3 3 3 2
w3 3 4 4 1
w4 2 2 2 2
w5 4 3 1 3
w6 1 4 2 3
;
run;
