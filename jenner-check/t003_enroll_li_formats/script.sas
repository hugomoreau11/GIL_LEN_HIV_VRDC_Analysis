%let input = _uplds;
%let StartingEnrollment = MBSF.MBSF_ABCD_2020;
%let HRT = SH054820; /*HRT processed FFS lib*/
%let out = SH054820;
%let pfx = GIL_BW;
%let pdeyr = 2020;

/*Summarize MM's Across all Fields*/
data &out..&pfx._StartEnrollTemp;
	set &StartingEnrollment.;

	array MDCR_Status_CODE_ (12) MDCR_Status_CODE_01-MDCR_Status_CODE_12 ;
	array CST_SHR_GRP_CD_ (12) CST_SHR_GRP_CD_01-CST_SHR_GRP_CD_12;
	array PTC_CNTRCT_ID_ (12) PTC_CNTRCT_ID_01-PTC_CNTRCT_ID_12;
	array PTD_CNTRCT_ID_ (12) PTD_CNTRCT_ID_01-PTD_CNTRCT_ID_12;
	array LI (12) LI1-LI12;

	/*Get total LI and Dual Month for each member, note that we have total enroll in prior step*/
	/*Arrays were giving warning 'invalid numeric data' for N and Y values, swapping to 1/0*/
	do i = 1 to 12;
		if CST_SHR_GRP_CD_[i] in  ('09','10','13') then LI[i] = 0;
			else LI[i] =1;
	end;
run;

*Read in GIL34_plan_type, create format (MNM - alternative to hash table or left join);
%macro crtfmt_plantype(tblname, fname, ftype);
data &tblname/view=&tblname;
set &input..GIL34_plan_type end=done;
retain fmtname "&fname" hlo ' ' type "&ftype";
length start $8;
start = trim(contract) || trim(PBP);
label=&tblname;
output;
if (done) then do;
	hlo="O";
	label='';
	output;
end;
proc format cntlin=&tblname;
run;
%mend crtfmt_plantype;

%crtfmt_plantype(C_D_Coverage, $C_D_Cov, C);
%crtfmt_plantype(SNP_Type, $SNP_Type, C);

