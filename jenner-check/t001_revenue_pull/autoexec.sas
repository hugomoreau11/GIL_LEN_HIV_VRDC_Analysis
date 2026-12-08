options obs=100; /* cap input rows for the captured run */
/* mock CMS RIF revenue/line tables standing in for the VRDC RIFQ2020 library */
libname RIFQ2020 (work);
libname SH054820 (work);
%macro mk(tbl, mo, hcpcs);
data RIFQ2020.&tbl._&mo.;
  length bene_id $15 clm_id 8 ClaimID $16 File $3 hcpcs_cd $5;
  ClaimID=''; File='';
  bene_id="B&mo.001"; clm_id=1000+&mo.; CLM_LINE_NUM=1; LINE_NUM=1; hcpcs_cd="&hcpcs."; REV_CNTR_UNIT_CNT=1; REV_CNTR_TOT_CHRG_AMT=1500+&mo.; CARR_LINE_MTUS_CNT=2; DMERC_LINE_MTUS_CNT=3; LINE_ALOWD_CHRG_AMT=900; output;
  bene_id="B&mo.002"; clm_id=2000+&mo.; CLM_LINE_NUM=2; LINE_NUM=2; hcpcs_cd='99213'; REV_CNTR_UNIT_CNT=1; REV_CNTR_TOT_CHRG_AMT=100; CARR_LINE_MTUS_CNT=1; DMERC_LINE_MTUS_CNT=1; LINE_ALOWD_CHRG_AMT=80; output;
run;
%mend mk;
%macro mkall;
%local i mo;
%do i=1 %to 2;
  %let mo=%sysfunc(putn(&i.,z2.));
  %mk(inpatient_revenue,&mo.,J1746)
  %mk(SNF_revenue,&mo.,99213)
  %mk(outpatient_revenue,&mo.,J1746)
  %mk(bcarrier_line,&mo.,J1746)
  %mk(hospice_revenue,&mo.,99213)
  %mk(hha_revenue,&mo.,99213)
  %mk(dme_line,&mo.,J1746)
%end;
%mend mkall;
%mkall
