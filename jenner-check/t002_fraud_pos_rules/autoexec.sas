options obs=100; /* cap input rows for the captured run */
libname disk ".";
data disk.txn_data_v9;
  infile datalines dlm='|';
  length product $4 Txn_type $12 decision $8 fraud $3 cty $20;
  input txn_id card_num timestamp amount product $ Txn_type $ decision $ fraud $ cty $ MCC;
  format timestamp datetime20.;
  datalines;
1|1001|1903856400|120|POS|Purchase|Approve|Yes|Toronto|7055
2|1001|1903946400|120|POS|Purchase|Approve|Yes|Toronto|7055
3|1001|1904036400|120|POS|Purchase|Approve|Yes|Toronto|7055
4|1001|1904126400|120|POS|Purchase|Approve|Yes|Toronto|7055
5|1001|1903870800|120|POS|Purchase|Approve|Yes|Toronto|7055
6|1001|1903960800|120|POS|Purchase|Approve|Yes|Toronto|7055
7|1001|1904050800|120|POS|Purchase|Approve|Yes|Toronto|7055
8|1001|1904140800|120|POS|Purchase|Approve|Yes|Toronto|7055
9|1001|1903885200|120|POS|Purchase|Approve|Yes|Toronto|7055
10|1002|1904378400|110|POS|Purchase|Approve|Yes|North Yrko|7055
11|1002|1904468400|110|POS|Purchase|Approve|Yes|North Yrko|7055
12|1002|1904558400|110|POS|Purchase|Approve|Yes|North Yrko|7055
13|1002|1904389200|110|POS|Purchase|Approve|Yes|North Yrko|7055
14|1002|1904479200|110|POS|Purchase|Approve|Yes|North Yrko|7055
15|1002|1904569200|110|POS|Purchase|Approve|Yes|North Yrko|7055
16|1002|1904400000|110|POS|Purchase|Approve|Yes|North Yrko|7055
17|1002|1904490000|110|POS|Purchase|Approve|Yes|North Yrko|7055
18|1002|1904580000|110|POS|Purchase|Approve|Yes|North Yrko|7055
19|2000|1903852800|75|POS|Purchase|Decline|Yes|Toronto|6845
20|2001|1903942800|76|POS|Purchase|Decline|Yes|Toronto|6845
21|2002|1904032800|77|POS|Purchase|Decline|Yes|Toronto|6845
22|2003|1904122800|78|POS|Purchase|Decline|Yes|Toronto|6845
23|2004|1904212800|79|POS|Purchase|Decline|Yes|Toronto|6845
24|2005|1903870800|80|POS|Purchase|Decline|Yes|Toronto|6845
25|2006|1903960800|81|POS|Purchase|Decline|Yes|Toronto|6845
26|2007|1904050800|82|POS|Purchase|Decline|Yes|Toronto|6845
27|2008|1904140800|83|POS|Purchase|Decline|Yes|Toronto|6845
28|2009|1904230800|84|POS|Purchase|Decline|Yes|Toronto|6845
29|2010|1903852800|85|POS|Purchase|Decline|Yes|Toronto|6845
30|2011|1903942800|86|POS|Purchase|Decline|Yes|Toronto|6845
31|3000|1903863600|40|POS|Purchase|Approve|No|Markham|7055
32|3001|1903950000|41|POS|Purchase|Approve|No|North York Centre|6011
33|3002|1904036400|42|POS|Purchase|Approve|No|Markham|2314
34|3003|1904122800|43|POS|Purchase|Approve|No|North York Centre|9999
35|3004|1904209200|44|POS|Purchase|Approve|No|Markham|7055
36|3005|1904295600|45|POS|Purchase|Approve|No|North York Centre|6011
37|3006|1904382000|46|POS|Purchase|Approve|No|Markham|2314
38|3007|1904468400|47|POS|Purchase|Approve|No|North York Centre|9999
39|3008|1904554800|48|POS|Purchase|Approve|No|Markham|7055
40|3009|1903863600|49|POS|Purchase|Approve|No|North York Centre|6011
41|3010|1903950000|50|POS|Purchase|Approve|No|Markham|2314
42|3011|1904036400|51|POS|Purchase|Approve|No|North York Centre|9999
43|4000|1903874400|200|ATM|Withdrawal|Approve|No|Toronto|6011
44|4001|1903960800|201|ATM|Withdrawal|Approve|No|Toronto|6011
45|4002|1904047200|202|ATM|Withdrawal|Approve|No|Toronto|6011
46|4003|1904133600|203|ATM|Withdrawal|Approve|No|Toronto|6011
47|4004|1904220000|204|ATM|Withdrawal|Approve|No|Toronto|6011
48|4005|1904306400|205|ATM|Withdrawal|Approve|No|Toronto|6011
;
run;
