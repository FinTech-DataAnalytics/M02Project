*Jordan Abel M02Project;
PROC IMPORT DATAFILE="/home/u64360188/sasuser.v94/Bitcoin_12_7_2025-2_8_2026_historical_data_coinmarketcap.csv"
    OUT=work.my_data
    DBMS=CSV
    REPLACE;
    GETNAMES=YES;
    DELIMITER=';'; 
RUN;

proc freq data=work.my_data; 
    tables name;
run;

proc freq data=work.my_data;
    tables timeOpen;
    format timeOpen year4.; /* Groups data by year */
run;