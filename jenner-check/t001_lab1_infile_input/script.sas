/* Lab 1 (#1 to #3): the three INPUT styles, reading from in-stream data in place of the raw .txt files */

data Lab1_level;
	infile datalines dlm='&' dsd;  /* Notice the consectutive usage of delimitter "&" being used*/
	input ID Name $ Gender $ Level $ Age;
datalines;
1&Ann&F&&23
2&Bob&M&Senior&31
3&Cy&M&Junior&27
4&Di&F&&45
;
run;
proc print data= Lab1_level;
run;

data Lab1_Patients;
	infile datalines;
	input 	ID 			1-4           /* Notice the arbitrary order when displaying selected fields */
			Age 		8-9
			Gender $ 	6
			Pulse		19-21
			Weight 		15-17
			Height		11-13;
datalines;
1001 M 45 170 150 072
1002 F 38 165 130 080
1003 M 52 180 190 068
;
run;
proc print data= Lab1_Patients;
run;

data Lab1_Date;
	infile datalines;
	input
	@1  Patient_id 2.
	@23 Age 	   2.
	@3  Start_date mmddyy10.
	@13 End_date   mmddyy10.;
datalines;
0101/15/202002/20/202034
0203/01/202003/30/202041
;
run;
proc print data= Lab1_Date;
format Start_date date9.
	   End_date   date9.;
run;
