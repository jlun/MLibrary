
%MACRO ssort(indata,index, other=);
    %IF %LENGTH(&other) ^= 0 %THEN %LET parameter = &other;
        %ELSE %LET parameter= ;

    PROC SORT DATA=&indata;
        BY &index &parameter;
    RUN;
%MEND ssort;

%MACRO scontent(indata);
    PROC CONTENTS DATA= &indata;
    run;
%MEND scontent;

%MACRO deldata(libsrc, dataset);
    proc datasets nodetails nolist lib=&libsrc;
        delete &dataset  ;
    run;
    quit;
%MEND deldata;
data work.pts;
    input id age;
    datalines;
3 40
1 25
2 31
;
run;
%ssort(work.pts, age, other=id);
proc print data=work.pts; run;
%scontent(work.pts);
%deldata(work, pts);
