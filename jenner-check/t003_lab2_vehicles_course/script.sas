/* Lab 2, Questions 1 and 3: monthly vehicle sales and course grades. In-stream tables stand in for the .xlsx imports */
data lab2_vehicles;
	input Type $ Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec;
datalines;
Sedan 120 110 130 125 140 150 145 138 128 122 135 160
SUV   200 190 210 220 235 240 238 230 215 205 225 250
Truck 180 175 190 195 205 210 208 200 188 182 198 220
;
run;

DATA newlab2SASdataset;
set  lab2_vehicles;
	 Unit = 'In Thousands';
	Ave_sales = MEAN(Jan, Feb, Mar, Apr, May, Jun, Jul, Aug, Sep, Oct, Nov, Dec);
    Total_sales = SUM(Jan, Feb, Mar, Apr, May, Jun, Jul, Aug, Sep, Oct, Nov, Dec);  		
	Max_sales = MAX(Jan, Feb, Mar, Apr, May, Jun, Jul, Aug, Sep, Oct, Nov, Dec);
	Min_sales = MIN(Jan, Feb, Mar, Apr, May, Jun, Jul, Aug, Sep, Oct, Nov, Dec);
	Range = Sum(Max_sales, - Min_sales);
	Max_pred_total_sales_in_2019 = (1.1 * total_sales);
	Min_pred_total_sales_in_2019 = (1.02 * total_sales);
	Pred2019max_compared_2018 = Sum(Max_pred_total_sales_in_2019, - total_sales);
	Pred2019min_compared_2018 = Sum(Min_pred_total_sales_in_2019, - total_sales);
run;

proc print DATA = newlab2SASdataset;
run;

data Lab2_Course;
	input Student $ Midterm1 Midterm2 Final Attendance Homework;
datalines;
A 95 92 96 100 98
B 85 80 82 90 88
C 72 70 75 80 78
D 65 60 62 70 66
E 50 45 40 60 55
;
run;

DATA New_Lab2_course;
SET Lab2_Course;
Weighted_Ave = ((0.2 * Midterm1) + (0.2 * Midterm2) + (0.4 * Final) + (0.1 * Attendance) + (0.1 * Homework)) /1;
 

 IF Weighted_Ave >= 90 THEN DO;
	grade = 'A';
	status = 'pass';
	end; /*in this case, 'end is needed notice 'do'*/
	
	Else if Weighted_Ave >= 80 then do;
	grade = 'B';
	status = 'pass';
	END;
	
	Else if Weighted_Ave >= 70 then do;
	grade = 'C';
	status = 'pass';
	END;
	
	Else if Weighted_Ave >= 60 then do;
	grade = 'D';
	status = 'pass';
	END;
	
	Else if Weighted_Ave < 60 then do;
	grade = 'F';
	status = 'fail';
	END;
	
	Else DO;
	grade = ' ';
	status = ' ';
	end;
	run;

proc print DATA = New_Lab2_course;
run;
