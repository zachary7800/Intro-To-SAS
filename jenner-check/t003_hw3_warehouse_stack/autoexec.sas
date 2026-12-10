/* cap input rows for the captured run */
options obs=100;

/* stand-in for the sheet that PROC IMPORT reads from WarehouseD.xlsx */
data WarehouseD;
length ShipID $ 4 City $ 11;
input ShipID $ Received : yymmdd10. Shipped : yymmdd10. City $ ZipCode;
format received shipped yymmdds10.;
datalines;
D001 2021-03-01 2021-03-03 Madison 53703
D002 2021-03-04 2021-03-12 Austin 78701
;
run;
