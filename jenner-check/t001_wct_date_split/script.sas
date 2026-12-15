%let YYYYMMDD=20090728;
%let MYTICKER=EXC;
%put the date is &YYYYMMDD for &MYTICKER;

data _null_;
	
	A=input(&YYYYMMDD ,12.);
	B= divide(A-mod(A,100),100);   /*200907*/
	C= divide(B-mod(B,100),100);   /*2009*/
	BB = put(B, 6. -L);
	call symput('a1',BB);
	CC = put(C, 4. -L);
	call symput('a2',CC);
	
run;

%put /wrds/nyse/taq_msec&a2./m&a1;
