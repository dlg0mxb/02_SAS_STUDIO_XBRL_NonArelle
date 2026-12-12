/* cap input rows for the captured run */
options obs=100;

/* sample stand-ins for the XBRL library tables (the xmlv2 import in 01_Import) and the EIOPA code table */
libname XBRL "%sysfunc(pathname(work))";
data X_EIOPA_CD;
  length XBRL_CD EIOPA_CD EIOPA_CATEGORY $40 EFFECTIVE_TO_DATE $24 XBRL_VERSION $10;
  infile datalines dlm="|" dsd;
  input XBRL_CD $ EIOPA_CD $ EIOPA_CATEGORY $ EFFECTIVE_TO_DATE $ XBRL_VERSION $;
  datalines;
s2c_AM:x1|1|IGT_TRANS_TYPE_DRVTS|31/12/9999  23:59:59|2.6.0
s2c_AM:x2|2|IGT_TRANS_TYPE_DRVTS|31/12/9999  23:59:59|2.6.0
s2c_UD:x1|1|USE_OF_DRVTS|31/12/9999  23:59:59|2.6.0
s2c_UD:x2|2|USE_OF_DRVTS|31/12/9999  23:59:59|2.6.0
;
run;

data XBRL.context;
  length context_id $20;
  input context_ORDINAL context_id $;
  datalines;
1 c1
2 c2
;
run;
data XBRL.scenario;
  input scenario_ORDINAL context_ORDINAL;
  datalines;
1 1
2 2
;
run;
data XBRL.typedMember;
  length typedMember_dimension $20 ID $100;
  input scenario_ORDINAL typedMember_dimension $ ID $;
  datalines;
1 s2c_dim:GX GX001
1 s2c_dim:IX IX001
1 s2c_dim:UI UI001
1 s2c_dim:ZS ZS001
2 s2c_dim:GX GX002
2 s2c_dim:IX IX002
2 s2c_dim:UI UI002
2 s2c_dim:ZS ZS002
;
run;

%macro mkchar(t, a, b);
data XBRL.&t;
  length &t $100 &t._contextRef $20;
  &t="&a"; &t._contextRef="c1"; output;
  &t="&b"; &t._contextRef="c2"; output;
run;
%mend;
%mkchar(si1380, IGT1, IGT1)
%mkchar(si1381, SI1, SI2)
%mkchar(ei1888, s2c_AM:x1, s2c_AM:x2)
%mkchar(ei1024, s2c_CU:EUR, s2c_CU:GBP)
%mkchar(ei1811, s2c_UD:x1, s2c_UD:x2)
%mkchar(si1332, ctrp-a, ctrp-b)

data XBRL.di1048;
  length di1048_contextRef $20;
  di1048="15JAN2016"d; di1048_contextRef="c1"; output;
  di1048="01FEB2016"d; di1048_contextRef="c2"; output;
  format di1048 yymmdd10.;
run;
data XBRL.di1041;
  length di1041_contextRef $20;
  di1041="31DEC2016"d; di1041_contextRef="c1"; output;
  di1041="01FEB2017"d; di1041_contextRef="c2"; output;
  format di1041 yymmdd10.;
run;
data XBRL.mi1111;
  length mi1111_contextRef $20;
  mi1111=1500000.5; mi1111_contextRef="c1"; output;
  mi1111=250000; mi1111_contextRef="c2"; output;
run;
data XBRL.mi1113;
  length mi1113_contextRef $20;
  mi1113=1520000.25; mi1113_contextRef="c1"; output;
  mi1113=251000.75; mi1113_contextRef="c2"; output;
run;

