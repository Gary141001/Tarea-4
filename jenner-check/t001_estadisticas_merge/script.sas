data attacking;
   infile datalines dsd truncover;
   input serial player_name :$30. club :$20. position :$12. assists corner_taken offsides dribbles match_played;
   datalines;
1,Bruno Fernandes,Man. United,Midfielder,7,10,2,7,7
2,Vinicius Junior,Real Madrid,Forward,6,3,4,83,13
2,Sane,Bayern,Midfielder,6,3,3,32,10
4,Antony,Ajax,Forward,5,3,4,28,7
5,Alexander-Arnold,Liverpool,Defender,4,36,0,9,9
5,De Bruyne,Man. City,Midfielder,4,18,0,14,10
5,Modric,Real Madrid,Midfielder,4,10,0,8,13
5,Joao Mario,Benfica,Midfielder,4,8,0,7,8
5,Mbappe,Paris,Forward,4,4,8,43,8
5,Gerard Moreno,Villarreal,Forward,4,0,3,9,7
5,Capoue,Villarreal,Midfielder,4,0,0,17,12
12,Parejo,Villarreal,Midfielder,3,36,0,4,12
12,Grimaldo,Benfica,Defender,3,11,1,10,10
12,MA14ller,Bayern,Forward,3,10,8,2,10
12,Arnold,Wolfsburg,Midfielder,3,10,0,1,6
12,Angelino,Leipzig,Defender,3,8,0,4,5
12,Coman,Bayern,Forward,3,4,4,59,9
12,Bernardo Silva,Man. City,Midfielder,3,2,3,18,11
12,Bellingham,Dortmund,Midfielder,3,1,1,24,6
12,Zapata,Atalanta,Forward,3,0,7,10,6
12,Lewandowski,Bayern,Forward,3,0,7,1,10
12,Joao Cancelo,Man. City,Defender,3,0,2,26,9
12,Cristiano,Sheriff,Defender,3,0,1,7,6
;
run;

data attempts;
   infile datalines dsd truncover;
   input serial player_name :$30. club :$20. position :$12. total_attempts on_target off_target blocked match_played;
   datalines;
1,Benzema,Real Madrid,Forward,45,23,13,9,12
2,Salah,Liverpool,Forward,42,22,11,9,13
3,Mahrez,Man. City,Midfielder,37,18,8,11,12
4,Sane,Bayern,Midfielder,33,13,12,8,10
5,Lewandowski,Bayern,Forward,31,19,8,4,10
6,Luis Diaz,Porto,Forward,29,11,7,11,13
7,Martinez,Inter,Forward,28,7,10,11,8
8,Mbappe,Paris,Forward,27,16,6,5,8
8,Vinicius Junior,Real Madrid,Forward,27,8,10,9,13
10,Havertz,Chelsea,Midfielder,26,11,9,6,9
10,Antony,Ajax,Forward,26,10,9,7,7
10,Messi,Paris,Forward,26,10,8,8,7
;
run;

data goals;
   infile datalines dsd truncover;
   input serial player_name :$30. club :$20. position :$12. goals right_foot left_foot headers others inside_area outside_areas penalties match_played;
   datalines;
1,Benzema,Real Madrid,Forward,15,11,1,3,0,13,2,3,12
2,Lewandowski,Bayern,Forward,13,8,3,1,1,13,0,3,10
3,Haller,Ajax,Forward,11,3,4,3,1,11,0,1,8
4,Salah,Liverpool,Forward,8,0,8,0,0,7,1,1,13
5,Nkunku,Leipzig,Midfielder,7,3,1,3,0,7,0,0,6
5,Mahrez,Man. City,Midfielder,7,1,4,2,0,7,0,2,12
7,Mbappe,Paris,Forward,6,6,0,0,0,6,0,0,8
7,Nunez,Benfica,Forward,6,5,0,1,0,6,0,1,10
7,Ronaldo,Man. United,Forward,6,5,0,1,0,4,2,0,7
7,Danjuma,Villarreal,Midfielder,6,3,3,0,0,6,0,1,11
7,Sane,Bayern,Midfielder,6,1,5,0,0,3,3,0,10
12,Firmino,Liverpool,Midfielder,5,3,1,1,0,4,1,0,6
12,ManA,Liverpool,Midfielder,5,2,3,0,0,5,0,0,13
12,Rodrygo,Real Madrid,Forward,5,2,2,1,0,5,0,0,10
12,Messi,Paris,Forward,5,0,5,0,0,3,2,2,7
;
run;

proc contents data=attacking; run;
proc contents data=attempts; run;
proc contents data=goals; run;

data players;
   merge attacking (IN=a) attempts (IN=b) goals (IN=c);
   by serial;
run;

data players_1;
   merge attacking (IN=a) attempts (IN=b) goals (IN=c);
   by serial;
   if a or b or c;
run;

data Estadisticas;
   merge attacking (IN=a) attempts (IN=b) goals (IN=c);
   by serial;
   if a or c and b;
run;

proc contents data=estadisticas; run;

data players_3;
   merge attacking (IN=a) attempts (IN=b) goals (IN=c);
   by serial;
   if a and b and c;
run;

data  Estadisticas_Goleadores;
     set Estadisticas(where=(goals>=5));
     run;

data  Estadisticas_Asistencias;
     set Estadisticas(where=(assists>=4));
     run;

data  Estadisticas_Barcelona;
     set Estadisticas;
     where club like '%Barcelon%';
     run;

data goals_1(keep=goals  position );
      set Estadisticas;
run;

proc univariate data=players;
        var goals;
run;

proc univariate data=Estadisticas;
        var goals;
run;

proc univariate data=Estadisticas;
        var penalties;
run;

proc tabulate data=Estadisticas;
       var goals;
       class club position;
       table club, position*goals;
run;

proc means data=Estadisticas;
        class club position;
         var goals;
         output out=mean_goals;
run;

proc tabulate data=Estadisticas;
       var penalties;
       class club position;
       table club, position*penalties;
run;

proc means data=Estadisticas;
            class club position;
            var penalties;
            output out=mean_penalties;
run;

proc univariate data=goals;
        var goals;
run;

proc univariate data=goals;
        var penalties;
run;

proc tabulate data=goals;
       var goals;
       class club position;
       table club, position*goals;
run;

proc means data=goals;
            class club position;
            var goals;
            output out=mean_goals;
run;

proc tabulate data=goals;
       var penalties;
       class club position;
       table club, position*penalties;
run;

proc means data=goals;
            class club position;
            var penalties;
            output out=mean_penalties;
run;
