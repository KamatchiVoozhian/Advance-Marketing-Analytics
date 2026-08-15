/* Derived from "Lab 2.sas" (BUMK726 - Statistical Programming).
   The original reads the ketchup panel data via:
     FILENAME REFFILE '/home/u59248883/BUMK726 - Statistical Programming/Ketchup.xlsx';
     PROC IMPORT DATAFILE=REFFILE DBMS=XLSX OUT=WORK.KETCHUP; GETNAMES=YES; RUN;
   and:
     libname MYDATA '/home/u59248883/BUMK726 - Statistical Programming';
     data work.ketchup; set mydata.ketchup2; run;
   Those paths are the author's local SAS Studio home directory and the
   original file isn't in the repo, so this bundle substitutes a small
   inline sample with the same columns (PrHeinz/PrHunts/PrDMonte price
   panel, gender, purchase month/day/year, CustID/Choice) the rest of the
   script (unchanged below) already expects. Everything from "Part3"
   onward is byte-identical to the original file. */

data ketchup;
    input CustID PrHeinz PrHunts PrDMonte gender $ month day year Choice $;
    datalines;
1001 1.79 1.59 1.49 F 3 14 2021 Heinz
1002 1.79 1.65 1.49 M 3 15 2021 Hunts
1003 1.89 1.59 999  F 3 16 2021 Heinz
1004 1.69 1.59 1.39 M 3 17 2021 DelMonte
1005 1.79 1.55 1.49 F 3 18 2021 Hunts
1006 1.75 1.59 1.45 F 3 19 2021 Heinz
1007 1.79 1.69 999  M 3 20 2021 Hunts
1008 1.65 1.59 1.49 F 3 21 2021 DelMonte
1009 1.79 1.59 1.29 M 3 22 2021 Heinz
1010 1.85 1.59 1.49 F 3 23 2021 Heinz
1011 1.79 1.49 1.39 M 3 24 2021 Hunts
1012 1.69 1.59 1.49 F 3 25 2021 DelMonte
1013 1.79 1.59 999  F 3 26 2021 Heinz
1014 1.75 1.65 1.45 M 3 27 2021 Hunts
1015 1.89 1.59 1.49 F 3 28 2021 Heinz
;
run;

*Part3;
data ketchup3;
 set ketchup;
 PriceDiff=PrHeinz-PrHunts;
 logPrHeinz=log(PrHeinz);
run;

*creating mean for ketchup3;
proc means data = ketchup3;
run;

*recode "999" value into missing "." means missing in SAS;
data ketchup3;
 set ketchup3;
 if PrDMonte=999   then   PrDMonte = . ;
run;
proc means data = ketchup3;
run;

*recoding string variable to numeric variable;
data ketchup3;
 set ketchup3;
 if gender='F' then female=1;
 if gender='M' then female=0;
 run;

PROC MEANS DATA=ketchup3;
RUN;

*date statement;
 data ketchup3;
  set ketchup3;
  PurchaseDate=mdy(month, day, year);
  format PurchaseDate MMDDYY10.;
  ReturnDate = PurchaseDate+180;
 format ReturnDate MMDDYY10.;
 run;

*create subset of dataset;
data FemaleCustomers;
 set ketchup;
 if gender='F';
 keep CustID gender  Choice;
run;

proc print data=ketchup3;
run;

proc print data=FemaleCustomers;
run;
