/* Clustering */
/*amount and total income*/
proc standard data = mysaslib.loan_cleaned out = totalincomeAmount mean = 0 std = 1;
    var totalincome loan_amount;
run;

proc fastclus data = totalincomeAmount out = amount_cluster
maxclusters=3 maxiter =100;
var totalincome loan_amount;
run;

proc sgplot;
	scatter y = loan_amount x=totalincome / group = cluster;
	title 'Relationship between Total Income and Loan Amount';
run;

 /*amount and ratio*/
proc standard data = mysaslib.loan_cleaned out = ratioAmount mean = 0 std = 1;
    var debt_ratio loan_amount;
run;

proc fastclus data = ratioAmount out = amount_cluster
maxclusters=3 maxiter =100;
var debt_ratio loan_amount;
run;

proc sgplot;
	scatter y = loan_amount x=debt_ratio / group = cluster;
	title 'Relationship between Debit Ratio and Loan Amount';
run;
