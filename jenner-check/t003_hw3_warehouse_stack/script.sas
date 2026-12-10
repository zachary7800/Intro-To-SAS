data WarehouseA;
infile datalines firstobs=2;
input ShipID $ Received : yymmdd10. Shipped : yymmdd10. Address & $24.;
City = scan(Address,1,',');
ZipCode = scan(Address,-1,' ')+0;
Warehouse = 'A';
format received shipped yymmdds10.;
keep ShipID Received Shipped City ZipCode Warehouse;
datalines;
ShipID Received Shipped Address
A001 2021-03-01 2021-03-03 Fairfax, VA 22030
A002 2021-03-02 2021-03-08 Akron, OH 44301
A003 2021-03-04 2021-03-05 Reno, NV 89501
;
run;

data WarehouseB;
infile datalines firstobs=2;
input ShipID $ Received : yymmdd10. Shipped : yymmdd10. City $11. ZipCode;
Warehouse = 'B';
format received shipped yymmdds10.;
datalines;
ShipID Received Shipped City ZipCode
B001 2021-03-01 2021-03-02 Boise      83702
B002 2021-03-03 2021-03-09 Tulsa      74103
B003 2021-03-05 2021-03-08 Omaha      68102
;
run;

data WarehouseC;
infile datalines firstobs=2 dlm='09'x;
input ShipID $ Received : yymmdd10. Shipped : yymmdd10. ZipCode City & $12.;
Warehouse = 'C';
format received shipped yymmdds10.;
datalines;
ShipID	Received	Shipped	Zip	City
C001	2021-03-02	2021-03-04	55401	Minneapolis
C002	2021-03-03	2021-03-10	80202	Denver
;
run;

data WarehouseAll;
set warehousea warehouseb warehousec warehoused;
if Warehouse in (' ') then Warehouse = 'D';
ProcessDays = shipped - received;
run;

data threedaysorless;
set warehouseall;
if ProcessDays in (1,2,3) then output;
label shipped = 'Ship Date' received = 'Receive Date';
proc sort data=threedaysorless;
by received;
run;

proc print label data=threedaysorless;
run;

proc freq data=warehouseall;
	table processdays;
run;
/*Proportion is the cumuluative propotion on the third line of this table, this was the best
I could figure out*/
