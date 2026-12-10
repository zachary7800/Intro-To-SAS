proc format;
	value BMIs		LOW-<18.5 = 'Underweight'
			        18.5-<25 = 'Normal'
			        25-<30 = 'Overweight'
		            30-HIGH = 'Obese';
			        run;


data Weight;
infile datalines dlm=',' firstobs=2;
input Diet $ Height Before After;
Lost = Before - After;
HeightM = Height / 100;
BMI = Before / (HeightM*HeightM);
BMI_group = BMI;
format BMI_group BMIs.;
keep Diet Height Before After Lost BMI BMI_group;
datalines;
Diet,Height,Before,After
A,165,60,52
A,172,60,58
A,170,101,99
A,165,82,76
A,181,96,90
A,164,101,95
A,182,65,59
A,167,98,91
A,161,85,77
A,173,64,55
A,166,102,96
A,158,70,64
B,183,80,74
B,171,69,62
B,163,70,70
B,160,78,74
B,174,87,82
B,162,89,88
B,170,65,58
B,166,73,68
B,177,65,60
B,161,58,55
B,166,84,81
B,162,102,98
;
run;

proc sort data=Weight;
by Diet;
run;
proc means data=weight maxdec=1 n mean stddev;
by Diet;
run;
proc sort data=weight;
by bmi_group;
run;
proc boxplot data=weight;
where diet = 'A';
plot lost*bmi_group;
by bmi_group;
run;
proc ttest data=Weight;
	class diet;
	var lost;
run;
/* H(null) = means are same
   H(alt) = means are different
   At 0.05 significance we do not reject the null hypothesis and conclude the difference in means
   is NOT statistically significant.
   Pvalue = 0.1355
*/




