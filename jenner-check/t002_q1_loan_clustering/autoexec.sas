/* cap input rows for the captured run */
options obs=100;
libname mysaslib ".";

/* 90-row sample of loan_train.xlsx, standing in for the PROC IMPORT of loan_train.csv */
data loan;
infile datalines dsd truncover;
length Gender $6 Married $3 Dependents $2 Education $13 Self_Employed $3 Area $9 Status $1;
input Gender $ Married $ Dependents $ Education $ Self_Employed $ Applicant_Income Coapplicant_Income Loan_Amount Term Credit_History Area $ Status $;
datalines;
Male,Yes,2,Graduate,Yes,331600,350000,8800000,360,1,Urban,Y
Female,Yes,0,Graduate,No,316600,0,3600000,360,1,Semiurban,Y
Female,No,0,Graduate,No,416600,0,11600000,360,0,Semiurban,N
Male,No,0,Graduate,No,206000,220900,13400000,360,1,Semiurban,Y
Male,Yes,,Graduate,No,566700,266700,18000000,360,1,Rural,Y
,No,0,Graduate,No,358300,0,9600000,360,1,Urban,N
,Yes,0,Graduate,Yes,208300,408300,16000000,360,,Semiurban,Y
Male,Yes,0,Graduate,No,1083300,0,23400000,360,1,Semiurban,Y
Male,Yes,0,Graduate,No,233300,241700,13600000,360,1,Urban,Y
Male,Yes,0,Graduate,No,317300,302100,13700000,360,1,Urban,Y
Female,Yes,0,Graduate,No,248400,230200,13700000,360,1,Semiurban,Y
Male,No,0,Graduate,No,628300,441600,20900000,360,0,Rural,N
Female,No,2,Graduate,,375000,208300,12000000,360,1,Semiurban,Y
Female,No,0,Graduate,No,150000,180000,10300000,360,0,Semiurban,N
Male,No,1,Graduate,No,3771900,0,15200000,360,1,Semiurban,Y
Male,Yes,0,Graduate,Yes,300000,0,6600000,360,1,Urban,Y
Male,Yes,0,Graduate,No,430100,0,11800000,360,1,Urban,Y
Male,No,0,Graduate,No,283300,185700,12600000,360,1,Rural,Y
Male,Yes,1,Graduate,No,315500,177900,14000000,360,1,Semiurban,Y
Male,,,Graduate,No,381600,75400,16000000,360,1,Urban,Y
Male,Yes,1,Graduate,Yes,866600,498300,37600000,360,0,Rural,N
Male,No,0,Graduate,No,316700,0,7400000,360,1,Urban,N
Male,Yes,0,Not Graduate,No,260000,191100,11600000,360,0,Semiurban,N
Male,Yes,0,Graduate,No,279900,225300,12200000,360,1,Semiurban,Y
Male,Yes,0,Graduate,No,359300,426600,13200000,180,0,Rural,N
Male,Yes,1,Graduate,No,1284100,1096800,34900000,360,1,Semiurban,N
Male,No,3+,Graduate,No,916700,0,18500000,360,1,Rural,Y
Male,Yes,2,Graduate,No,400900,171700,11600000,360,1,Semiurban,Y
Male,No,0,Graduate,,1287600,0,40500000,360,1,Semiurban,Y
Male,Yes,0,Not Graduate,,289400,279200,15500000,360,1,Rural,Y
Female,Yes,1,Graduate,No,460800,284500,14000000,180,1,Semiurban,Y
Male,Yes,2,Graduate,No,625000,169500,21000000,360,1,Semiurban,Y
Male,Yes,2,Graduate,No,334000,171000,15000000,360,0,Rural,N
Male,Yes,0,Graduate,No,323200,195000,10800000,360,1,Rural,Y
Male,No,0,Graduate,No,333300,0,7000000,360,1,Urban,Y
Female,No,1,Graduate,No,381200,0,11200000,360,1,Rural,Y
Female,Yes,0,Graduate,Yes,550000,0,10500000,360,0,Rural,N
Male,Yes,0,Graduate,,574600,0,25500000,360,,Urban,N
Male,Yes,0,Graduate,No,625000,0,12800000,360,1,Semiurban,Y
Male,Yes,1,Graduate,Yes,345000,207900,16200000,360,1,Semiurban,Y
Male,Yes,1,Graduate,No,687500,0,20000000,360,1,Semiurban,Y
Male,Yes,2,Graduate,Yes,600000,0,20500000,240,1,Semiurban,N
Female,No,1,Not Graduate,No,460600,0,8100000,360,1,Rural,N
Male,Yes,0,Graduate,No,316600,206400,10400000,360,0,Urban,N
Male,Yes,,Graduate,No,1365000,0,0,360,1,Urban,Y
Male,No,0,Not Graduate,No,488500,0,4800000,360,1,Rural,Y
Male,Yes,1,Graduate,No,162500,180300,9600000,360,1,Urban,Y
Male,Yes,2,Graduate,No,295700,0,8100000,360,1,Semiurban,Y
Male,Yes,3+,Not Graduate,No,264700,158700,17300000,360,1,Rural,N
Male,Yes,2,Graduate,No,328300,203500,14800000,360,1,Urban,Y
Male,Yes,1,Graduate,No,428300,300000,17200000,84,1,Rural,N
Female,No,0,Not Graduate,No,340000,0,9500000,360,1,Rural,N
Male,No,0,Graduate,No,419100,0,12000000,360,1,Rural,Y
Female,No,0,Graduate,No,291700,0,8400000,360,1,Semiurban,Y
Male,Yes,0,Graduate,No,307500,241600,13900000,360,1,Rural,Y
Male,Yes,1,Graduate,No,606500,200400,25000000,360,1,Semiurban,Y
Male,Yes,,Not Graduate,No,307400,180000,12300000,360,0,Semiurban,N
Male,No,0,Graduate,No,250000,2000000,10300000,360,1,Semiurban,Y
Male,Yes,0,Graduate,No,227500,206700,0,360,1,Urban,Y
Male,Yes,1,Not Graduate,No,533300,113100,18600000,360,,Urban,Y
Male,Yes,1,Graduate,No,288200,184300,12300000,480,1,Semiurban,Y
Male,Yes,0,Not Graduate,No,225300,203300,11000000,360,1,Rural,Y
Male,Yes,0,Graduate,No,1488000,0,9600000,360,1,Semiurban,Y
Male,Yes,3+,Graduate,No,551600,1130000,49500000,360,0,Semiurban,N
Male,Yes,0,Graduate,No,481700,92300,12000000,180,1,Urban,Y
Male,No,0,Graduate,Yes,716700,0,12800000,360,1,Urban,Y
Male,No,0,Graduate,No,856600,0,21000000,360,1,Urban,Y
Male,No,1,Not Graduate,Yes,276900,154200,19000000,360,,Semiurban,N
Male,Yes,2,Not Graduate,No,219200,174200,4500000,360,1,Semiurban,Y
Male,No,0,Graduate,No,531600,0,13600000,360,1,Urban,Y
Male,Yes,0,Graduate,No,243900,333300,12900000,360,1,Rural,Y
Male,No,1,Graduate,No,1125000,0,19600000,360,,Semiurban,N
Female,No,0,Graduate,No,266700,162500,8400000,360,,Urban,Y
Male,Yes,2,Graduate,No,539100,0,13000000,360,1,Urban,Y
Female,No,0,Graduate,No,315900,0,10000000,360,1,Semiurban,Y
Male,Yes,1,Graduate,,416600,336900,20100000,360,,Urban,N
Female,No,0,Not Graduate,No,435000,0,15400000,360,1,Rural,Y
Male,Yes,0,Not Graduate,Yes,469500,0,9600000,,1,Urban,Y
Male,Yes,1,Not Graduate,No,339900,164000,11100000,180,1,Urban,Y
Female,No,0,Not Graduate,No,196300,0,5300000,360,1,Semiurban,Y
Male,Yes,0,Not Graduate,Yes,434400,73600,8700000,360,1,Semiurban,N
Male,Yes,3+,Not Graduate,No,352200,0,8100000,180,1,Rural,N
Male,No,0,Graduate,No,581500,366600,31100000,360,1,Rural,N
Male,No,0,Not Graduate,No,318900,259800,12000000,,1,Rural,Y
Male,Yes,2,Graduate,No,307300,810600,20000000,360,1,Urban,Y
Male,Yes,2,Not Graduate,No,391700,0,12400000,360,1,Semiurban,Y
Female,No,0,Graduate,Yes,346300,0,12200000,360,,Urban,Y
Female,Yes,0,Not Graduate,No,214900,323700,17800000,360,0,Semiurban,N
Male,Yes,3+,Graduate,No,266600,208300,9500000,360,1,Rural,Y
Male,Yes,2,Graduate,No,500000,366700,23600000,360,1,Semiurban,Y
;
run;

/* cleaning step from Q1.sas, so mysaslib.loan_cleaned exists */
/* Data cleaning */
DATA mysaslib.loan_cleaned ;
SET loan;
IF missing(Gender) THEN Gender=" ";
ELSE IF Gender="Male" THEN Gender="1";
ELSE Gender="0";


IF missing(Married) THEN Married=" ";
ELSE IF Married="Yes" THEN Married="1";
ELSE Married="0";


IF missing(Dependents) THEN Dependents=" ";
ELSE IF Dependents="3+" THEN Dependents="3";

IF Education="Graduate" THEN Education="0";
ELSE Education="1";

IF missing(Self_Employed) THEN Self_Employed=" ";
ELSE IF Self_Employed="Yes" THEN Self_Employed="1";
ELSE Self_Employed="0";

IF missing(Term) THEN Term=.;
IF missing(Credit_History) THEN Credit_History=" ";

IF Area="Urban" THEN Area="0";
ELSE IF Area="Rural" THEN Area="1";
ELSE Area="3";

IF Status="Y" THEN Status="1";
ELSE Status="0";

IF Loan_Amount="0" THEN delete;

/* Create new variable */
TotalIncome= Applicant_Income+Coapplicant_Income;
Debt_ratio= Loan_Amount/TotalIncome;

/* Convert character variable to numeric variable */
GenderN =INPUT(Gender,5.);
MarriedN =INPUT(Married,5.);
DependentsN =INPUT(Dependents,5.);
EducationN =INPUT(Education,5.);
Self_EmployedN =INPUT(Self_Employed,5.);
AreaN =INPUT(Area,5.);
StatusN =INPUT(Status,5.);

/* Drop unnecessary variables */
Drop Gender Married Dependents Education Self_Employed Area Status;

