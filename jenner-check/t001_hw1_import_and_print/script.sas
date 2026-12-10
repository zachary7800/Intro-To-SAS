libname STATS725 '.';

/*Question 1*/
data STATS725.Crops;
infile datalines firstobs=2;
input Group $ Value;
datalines;
Group Value
A 10.2
A 11.5
B 9.8
B 12.1
C 13.4
C 12.7
;
run;

data first5crops;
set STATS725.Crops (obs=5);
run;

proc print data=first5crops;
run;

/*Question 2*/
data Crops2;
infile datalines firstobs=2 obs=6 dlm='09'x;
input Group $ Value;
datalines;
Group	Value
A	10.2
A	11.5
B	9.8
B	12.1
C	13.4
C	12.7
;
run;

proc print data=Crops2;
run;

/*Question 3*/
data Crops3;
infile datalines firstobs=2;
input GroupA GroupB GroupC GroupD GroupE;
datalines;
A B C D E
1.1 2.2 3.3 4.4 5.5
1.2 2.1 3.4 4.3 5.6
1.0 2.3 3.2 4.5 5.4
;
run;

data Crops4 (keep=Group Yield);
set Crops3;
Group = 'A';
Yield = GroupA;
output;
Group = 'B';
Yield = GroupB;
output;
Group = 'C';
Yield = GroupC;
output;
Group = 'D';
Yield = GroupD;
output;
Group = 'E';
Yield = GroupE;
output;
run;

proc print data=Crops4;
run; 

/*Question 4*/
data Donors;
infile datalines firstobs=2;
input Donor & $15. Class & $10. Donation comma7. Date & DATE9.;
format Donation dollar7. Date MMDDYY10.;
datalines;
Name  Class  Amount  Date
Ann Lee  Senior  $1,250 05MAY2020
Bob Ray  Junior  $0,300 17JUN2021
Cy Wong  Alumni  $2,000 01JAN2019
;
run;

proc print data=Donors;
run;

/*Question 5*/
data Hours;
infile datalines dlm='09'x;
input Name $ Hours @@;
datalines;
Ann	12	Bob	8
Cy	15	Dee	9
;
run;

proc print data=Hours;
run;

/*Question 6*/
data Pines;
input Plot $ cyc $ ngpine;
datalines;
7 4 1.30
8 4 4.67
160 4 6.87
257 5 1.48
160 5 1.68
run;

proc print data=Pines;
title 'Zach Smith';
run;









