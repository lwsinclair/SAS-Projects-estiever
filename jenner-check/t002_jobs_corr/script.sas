/* Adapted from mis581projectdata.sas — original imported 6 CSV files from
   /home/u37600938/MIS_581_Capstone_Project/;
   replaced with inline DATALINES covering the job-category subsets
   (All jobs, Chief, Director, Manager, Principal, Supervisor) */

/* All job titles dataset */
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

/* Supervisor subset */
DATA supervisor;
    INPUT Job_Title $ Apps_Rec Female Male Unknown_Gender;
    DATALINES;
Supv_I         45 22 21 2
Supv_II        38 17 19 2
Supv_III       29 12 16 1
Supv_Sr        21  9 11 1
;
RUN;

/* Principal subset */
DATA principal;
    INPUT Job_Title $ Apps_Rec Female Male Unknown_Gender;
    DATALINES;
Princ_Anlst    52 28 22 2
Princ_Engr     34  8 24 2
Princ_Clerk    61 43 17 1
;
RUN;

/* Manager subset */
DATA manager;
    INPUT Job_Title $ Apps_Rec Female Male Unknown_Gender;
    DATALINES;
Mgr_Ops        22 11 10 1
Mgr_Budget     17  8  8 1
Mgr_HR         31 21  9 1
;
RUN;

/* Director subset */
DATA director;
    INPUT Job_Title $ Apps_Rec Female Male Unknown_Gender;
    DATALINES;
Dir_Finance    14  7  6 1
Dir_Planning   19  9  9 1
Dir_Ops        12  5  6 1
;
RUN;

/* Chiefs subset */
DATA chiefs;
    INPUT Job_Title $ Apps_Rec Female Male Unknown_Gender;
    DATALINES;
Chief_Admin     9  4  4 1
Chief_Engr     11  3  7 1
Chief_Finance   8  4  3 1
;
RUN;

/* Correlations — replicating the six PROC CORR blocks from the original */
proc corr data=WORK.JOBS pearson nosimple noprob plots=none;
    var Apps_Rec;
    with Female Male Unknown_Gender;
TITLE 'Correlation for All job titles by Gender by Eric Stiever';
run;

proc corr data=WORK.SUPERVISOR pearson nosimple noprob plots=none;
    var Apps_Rec;
    with Female Male Unknown_Gender;
TITLE 'Correlation for "Supervisor" job titles by Gender by Eric Stiever';
run;

proc corr data=WORK.PRINCIPAL pearson nosimple noprob plots=none;
    var Apps_Rec;
    with Female Male Unknown_Gender;
TITLE 'Correlation for "Principal" job titles by Gender by Eric Stiever';
run;

proc corr data=WORK.MANAGER pearson nosimple noprob plots=none;
    var Apps_Rec;
    with Female Male Unknown_Gender;
TITLE 'Correlation for "Manager" job titles by Gender by Eric Stiever';
run;

proc corr data=WORK.DIRECTOR pearson nosimple noprob plots=none;
    var Apps_Rec;
    with Female Male Unknown_Gender;
TITLE 'Correlation for "Director" job titles by Gender by Eric Stiever';
run;

proc corr data=WORK.CHIEFS pearson nosimple noprob plots=none;
    var Apps_Rec;
    with Female Male Unknown_Gender;
TITLE 'Correlation for "Chiefs" job titles by Gender by Eric Stiever';
run;
