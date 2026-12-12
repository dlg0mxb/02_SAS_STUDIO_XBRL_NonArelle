/* cap input rows for the captured run */
options obs=100;

/* sample stand-ins for the XBRL library tables, the SDW_CONTEXT import and the EIOPA code table */
libname XBRL "%sysfunc(pathname(work))";
data X_EIOPA_CD;
  length XBRL_CD EIOPA_CD EIOPA_CATEGORY $40 EFFECTIVE_TO_DATE $24 XBRL_VERSION $10;
  infile datalines dlm="|" dsd;
  input XBRL_CD $ EIOPA_CD $ EIOPA_CATEGORY $ EFFECTIVE_TO_DATE $ XBRL_VERSION $;
  datalines;
s2c_AM:x1|1|IGT_TRANS_TYPE_DRVTS|31/12/9999  23:59:59|2.6.0
s2c_AM:x2|2|IGT_TRANS_TYPE_DRVTS|31/12/9999  23:59:59|2.6.0
s2c_AM:x3|3|IGT_TRANS_TYPE_DRVTS|01/01/2015  00:00:00|2.5.0
s2c_UD:x1|1|USE_OF_DRVTS|31/12/9999  23:59:59|2.6.0
s2c_UD:x2|2|USE_OF_DRVTS|31/12/9999  23:59:59|2.6.0
;
run;

data XBRL.filingIndicator; length filingIndicator $20; filingIndicator="S.36.02"; run;
data XBRL.identifier; length identifier $40; identifier="213800FF2R23ALJQOP04"; run;
data XBRL.period; instant="31DEC2016"d; format instant yymmdd10.; run;
data SDW_CONTEXT;
  length F1 F2 $20;
  F1="CONTEXT"; F2="42795"; output;
  F1="OTHER"; F2="1"; output;
run;

