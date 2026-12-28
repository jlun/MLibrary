

%MACRO m2t1(master_data, indata, outdata, index, section=left );
    %if &section = left  %THEN %LET section2 = if aa;
    %if &section = right  %THEN %LET section2 = if bb;
    %if &section = inter  %THEN %LET section2 = if aa and bb ;
    %if &section = out %THEN %LET section2 = ;

    PROC SORT DATA=&master_data; by &index; RUN;
    PROC SORT DATA=&indata; by &index; RUN;
    DATA &outdata;
        MERGE &master_data (in=aa) &indata (in=bb);
        by &index;
        &section2 ;
    run;
    PROC SORT DATA=&outdata; by &index; RUN;
%MEND m2t1;


data master;
    input id name $;
    datalines;
1 Ann
2 Bob
3 Cy
;
run;
data other;
    input id score;
    datalines;
2 80
3 90
4 70
;
run;
%m2t1(master, other, leftjoin, id);
proc print data=leftjoin; run;
%m2t1(master, other, both, id, section=inter);
proc print data=both; run;
