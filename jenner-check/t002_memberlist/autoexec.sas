options obs=100; /* cap input rows for the captured run */
/* mock CMS Part D event tables standing in for the VRDC pde2020 library */
libname pde2020 (work);
libname SH054820 (work);
data pde2020.PDE_DEMO_2020_01;
  length BENE_ID $15 PROD_SRVC_ID $19;
  BENE_ID='B001'; PROD_SRVC_ID='62064012201'; output;
  BENE_ID='B002'; PROD_SRVC_ID='49702025018'; output;
  BENE_ID='B003'; PROD_SRVC_ID='00000000000'; output;
run;
data pde2020.PDE_DEMO_2020_02;
  length BENE_ID $15 PROD_SRVC_ID $19;
  BENE_ID='B001'; PROD_SRVC_ID='62064012202'; output;
  BENE_ID='B004'; PROD_SRVC_ID='49702025018'; output;
run;
/* FFS member list as produced by the revenue-file step */
data SH054820.GIL_BW_memberlist_FFS;
  length bene_id $15;
  bene_id='B001'; TROGARZO_FFS=1; output;
  bene_id='B005'; TROGARZO_FFS=1; output;
run;
