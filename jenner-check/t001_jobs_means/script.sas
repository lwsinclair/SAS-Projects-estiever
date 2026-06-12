/* Adapted from mis581projectdata.sas — original imported Job_Apps.csv
   from /home/u37600938/MIS_581_Capstone_Project/;
   replaced with inline DATALINES matching the same column schema
   (Apps_Rec, Female, Male, Unknown_Gender) */

TITLE 'Total City of Los Angeles Municipal Job Applicants by Eric Stiever';

DATA jobs;
    INPUT Job_Title $ Apps_Rec Female Male Unknown_Gender;
    DATALINES;
Admin_Asst    124 82 38 4
Budget_Anlst   56 29 25 2
Civil_Engr     43 10 31 2
Data_Anlst     78 40 35 3
Enviro_Ofcr    31 18 12 1
Finance_Mgr    22 11 10 1
Graphics_Dsgn  19 12  7 0
HR_Spec        67 51 15 1
Inspector      45 15 28 2
Jr_Clerk       88 54 32 2
;
RUN;

PROC MEANS DATA=jobs mean std min max median;
    VAR Apps_Rec Female Male Unknown_Gender;
RUN;
QUIT;
