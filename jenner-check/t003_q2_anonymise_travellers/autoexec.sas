/* cap input rows for the captured run */
options obs=100;
libname mysaslib ".";

/* small stand-ins for mysaslib.japan_travellers and mysaslib.hk_districts */
data mysaslib.japan_travellers;
length full_name $30 telephone $12 district $20 region $20;
input full_name & $30. telephone $ district & $20. region & $20.;
datalines;
Chan Tai Man  91234567  Sha Tin  New Territories
Wong Siu Ming  92345678  Mong Kok  Kowloon
Lee Mei Ling  93456789  Wan Chai  Hong Kong Island
Cheung Ka Yan  94567890  Tuen Mun  New Territories
Lau Hei Yee  95678901  Kwun Tong  Kowloon
;
run;

data mysaslib.hk_districts;
length district $20 region $20;
input district & $20. region & $20.;
datalines;
Central  Hong Kong Island
Wan Chai  Hong Kong Island
Eastern  Hong Kong Island
Southern  Hong Kong Island
Yau Tsim Mong  Kowloon
Sham Shui Po  Kowloon
Kowloon City  Kowloon
Wong Tai Sin  Kowloon
Kwun Tong  Kowloon
Tsuen Wan  New Territories
Tuen Mun  New Territories
Yuen Long  New Territories
North  New Territories
Tai Po  New Territories
Sha Tin  New Territories
Sai Kung  New Territories
Kwai Tsing  New Territories
Islands  New Territories
;
run;
