/* Lab 4: one- and two-dimensional arrays, and rotating a table. In-stream tables stand in for the .xlsx imports */
data lab4_scoredata0;
	input id score1 score2 score3;
datalines;
1 80 777 75
2 777 85 82
3 78 79 777
4 85 90 88
5 75 777 80
;
run;

Data lab4_scoredata1 (drop = i score_var); /* (ii.) Dropping array index var and score1-score3 vars */
set lab4_scoredata0;
	ARRAY score_var (3) score1 score2 score3;
	DO i = 1 TO 3;
		IF score_var(i) = 777 THEN score_var(i) = . ;
	END;

proc means data = lab4_scoredata1; /* (iii.) Using PROC MEANS on three score variables */
var score1 score2 score3;
run;
	
Data lab4_scoredata2 (drop = i); /* (iv.) Creating a new SAS dataset */
set lab4_scoredata1	;
	ARRAY score(3) score1 score2 score3;
	array average{3} _temporary_(79.5 81.9 79.1);
	array score_diff(3);
		do i = 1 to 3;
		score_diff{i} = score{i} - average{i};
	end;
run;
			
proc print data = lab4_scoredata2; /* (v.) Printing new dataset */
run;

data lab4_vehicles_monthly;
	input Type $ Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec;
datalines;
Sedan 120 110 130 125 140 150 145 138 128 122 135 160
SUV   200 190 210 220 235 240 238 230 215 205 225 250
Truck 180 175 190 195 205 210 208 200 188 182 198 220
;
run;

data lab4_vehicles_quarterly (drop=i j); /* (i.) Creating quarterly sales dataset using two-dimensional arrays */
   set lab4_vehicles_monthly;
   array m{4,3} Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec;
   array Qtr{4};
   do i=1 to 4;
      qtr{i}=0; 
      do j=1 to 3;
         qtr{i}+m{i,j};
      end;
   end;
run;

proc print data = lab4_vehicles_quarterly (keep = type qtr1 qtr2 qtr3 qtr4);
run;

data lab4_vehicles_rotate (drop = qtr1-qtr4 Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec);
	set lab4_vehicles_quarterly;
	array contrib{4} Qtr1-Qtr4; /* (i.) Creating four rows, transforming dataset into a long form */
	do Qtr = 1 to 4;
		Sales = contrib{qtr};
		output;
	end;
run;
	
proc print data = lab4_vehicles_rotate (keep = Type Qtr Sales);
run;
