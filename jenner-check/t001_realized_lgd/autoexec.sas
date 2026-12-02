options obs=100; /* cap input rows for the captured run */
libname disk ".";
data disk.client;
  input id name $ ;
  datalines;
1 Acme
2 Birch
3 Cedar
4 Delta
;
run;
data disk.facility;
  input id fid outstanding df_date;
  datalines;
1 101 10000 21915
2 102 5000 21946
3 103 0 21915
4 104 8000 21976
5 105 3000 21915
;
run;
data disk.transaction;
  input fid trans_date :$9. trans_amt;
  datalines;
101 15JAN2020 2000
101 15MAR2020 3000
101 20JUN2020 1500
102 10FEB2020 1000
102 10AUG2020 2500
103 01JAN2020 500
104 15MAY2020 4000
104 15SEP2020 2000
;
run;
