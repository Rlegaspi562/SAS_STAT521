/* Lab 2, Question 2: poverty rates by state. Small in-stream table stands in for Lab2_Poverty.xlsx */
data Lab2_poverty;
	input state $ 1-14 year_2015 year_2016 year_2017;
datalines;
Mississippi    21.9 20.8 19.8
New Hampshire   7.3  7.3  7.3
Texas          15.9 15.6 14.7
Ohio           14.8 14.9 14.0
Utah           10.2  9.7 10.3
;
run;

DATA new_lab2_poverty;
set Lab2_poverty;
	Unit = 'Percentage';

	Average_poverty_rate = MEAN(year_2017, year_2016, year_2015);
	Maximum_poverty_rate = MAX(year_2017, year_2016, year_2015);
	Poverty_rate_changes_2015to2016	= year_2016 - year_2015;
	Poverty_rate_changes_2016to2017 = year_2017 - year_2016;
	
	if Average_poverty_rate < 10 then do;
	level =  'Below 10%';
	END;
	
	Else if Average_poverty_rate < 15 then do;
	level =  'Moderate';
	END;
	
	Else if Average_poverty_rate < 20 then do;
	level =  'High';
	END;
	
	Else if Average_poverty_rate >= 20 then do;
	level =  'Very High';
	END;
	
	Else DO;
	level =  'NA';
	END;
	
	
	If Poverty_rate_changes_2015to2016 AND Poverty_rate_changes_2016to2017 <0 then
	note ='Improve consecutively';
	
	
	ELSE If Poverty_rate_changes_2015to2016 AND Poverty_rate_changes_2016to2017 >0 then 
	note = 'Worsen consecutively';
	
	
	ELSE If Poverty_rate_changes_2015to2016 AND Poverty_rate_changes_2016to2017 =0 then 
	note = 'Unchanged';
	
	Else
	note = 'Fluctuate';
	
run;

proc print DATA = new_lab2_poverty;
run;
