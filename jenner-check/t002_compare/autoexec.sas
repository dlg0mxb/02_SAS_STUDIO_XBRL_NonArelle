/* cap input rows for the captured run */
options obs=100;

/* sample stand-ins for the two part-A views that 03_BuildXBRL and 04_BuildSDW produce */
data SDW_S360204_PARTA_VW;
  length C0010 C0080 C0060 $100;
  input C0010 $ C0080 $ C0060 $ C0140;
  format C0140 12.2;
  datalines;
GX003 UI003 ZS001 -75000.10
GX001 UI001 ZS001 1500000.50
GX002 UI002 ZS002 250000
;
run;
data ARG_S360204_PARTA_VW;
  length C0010 C0080 C0060 $100;
  input C0010 $ C0080 $ C0060 $ C0140;
  format C0140 12.2;
  datalines;
GX002 UI002 ZS002 250000
GX001 UI001 ZS001 1500000.50
GX003 UI003 ZS009 -75000.00
;
run;

