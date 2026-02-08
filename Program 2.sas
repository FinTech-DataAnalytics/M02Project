*Jordan Abel M02Project;
PROC UNIVARIATE DATA=WORK.IMPORT;
	VAR total_volume;
	HISTOGRAM total_volume / NORMAL;
	TITLE "Distribution of Daily Trading Volume";
RUN;