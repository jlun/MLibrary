%MACRO s2t1(indata1, indata2, outdata, index, eventdt, prefix=dia);
    DATA &outdata;
        SET &indata1  &indata2;
        &prefix.dt = &eventdt;
        &prefix = 1;
        *keep id &prefix &prefix.dt;
    run;
    PROC SORT DATA=&outdata; by &index; RUN;
%MEND s2t1;


data a; input id n; datalines;
1 5
1 6
2 7
;
run;
data b; input id n; datalines;
3 8
;
run;
%s2t1(a, b, ab, id, n, prefix=dia);
proc print data=ab; run;
