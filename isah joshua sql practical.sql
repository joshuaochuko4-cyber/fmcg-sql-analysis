USE FMCG_DB
SELECT TOP 10 * FROM FMCG

USE FMCG_DB
EXEC sp_help 'FMCG';


  WITH max_year AS (
  SELECT MAX(YEARS) AS latest_year FROM FMCG
 ),
 territory_map AS (
  SELECT
    COUNTRIES,
    CASE
      WHEN COUNTRIES IN ('Nigeria', 'Ghana', 'Sierra Leone', 'Liberia', 'Gambia') THEN
 'Anglophone'
      WHEN COUNTRIES IN ('Senegal', 'Togo', 'Benin', 'Ivory Coast', 'Cameroon', 'Burkina Faso',
 'Mali', 'Niger', 'Guinea') THEN 'Francophone'
      ELSE 'Other'
    END AS Territory
  FROM (SELECT DISTINCT COUNTRIES FROM FMCG) t
 )SELECT
  t.Territory,
  SUM(f.PROFIT) AS Total_Profit
 FROM FMCG f
 JOIN territory_map t ON f.COUNTRIES = t.COUNTRIES
 WHERE f.YEARS BETWEEN (SELECT latest_year - 2 FROM max_year) AND (SELECT latest_year FROM
 max_year)
 GROUP BY t.Territory
 ORDER BY Total_Profit DESC;


  WITH sums AS (
  SELECT
    CASE
      WHEN COUNTRIES IN ('Nigeria','Ghana','Sierra Leone','Liberia','Gambia') THEN 'Anglophone'
      WHEN COUNTRIES IN ('Senegal','Togo','Benin','Ivory Coast','Cameroon','Burkina
 Faso','Mali','Niger','Guinea') THEN 'Francophone'
      ELSE 'Other'
    END AS territory,
    SUM(PROFIT) AS total_profit
  FROM FMCG
  WHERE YEARS BETWEEN (SELECT MAX(YEARS)-2 FROM FMCG) AND (SELECT MAX(YEARS) FROM FMCG)
  GROUP BY CASE
      WHEN COUNTRIES IN ('Nigeria','Ghana','Sierra Leone','Liberia','Gambia') THEN 'Anglophone'
      WHEN COUNTRIES IN ('Senegal','Togo','Benin','Ivory Coast','Cameroon','Burkina
 Faso','Mali','Niger','Guinea') THEN 'Francophone'
      ELSE 'Other'
    END
 )
 SELECT
  territory,
  total_profit,
  ROUND(100.0 * (total_profit / SUM(total_profit) OVER ()),2) AS pct_share
 FROM sums;


 SELECT TOP 1 COUNTRIES, SUM(PROFIT) AS Profit_2019
 FROM FMCG
 WHERE YEARS = 2019
 GROUP BY COUNTRIES
 ORDER BY Profit_2019 DESC;


 SELECT TOP 1 YEARS AS Year, SUM(PROFIT) AS Total_Profit
 FROM FMCG
 GROUP BY YEARS
 ORDER BY Total_Profit DESC;


  SELECT TOP 1 MONTHS AS MonthName, SUM(PROFIT) AS TotalProfit
 FROM FMCG
 GROUP BY MONTHS
 ORDER BY TotalProfit ASC;


  SELECT MIN(PROFIT) AS Min_Profit_Dec2018
 FROM FMCG
 WHERE YEARS = 2018 AND LOWER(MONTHS) = 'december';


  WITH monthly AS (
  SELECT MONTHS, SUM(PROFIT) AS month_profit
  FROM FMCG
  WHERE YEARS = 2019
  GROUP BY MONTHS
 )
 SELECT MONTHS, month_profit,
  ROUND(100.0 * month_profit / (SELECT SUM(month_profit) FROM monthly),2) AS pct_of_2019
 FROM monthly
 ORDER BY month_profit DESC


 SELECT TOP 1 BRANDS, SUM(PROFIT) AS Total_Profit
 FROM FMCG
 WHERE COUNTRIES = 'Senegal'
 GROUP BY BRANDS
 ORDER BY Total_Profit DESC;


  SELECT YEARS, MONTHS, SUM(PROFIT) AS Total_Profit
 FROM FMCG
 GROUP BY YEARS, MONTHS
 ORDER BY YEARS,
  CASE WHEN MONTHS='January' THEN 1 WHEN MONTHS='February' THEN 2 WHEN MONTHS='March' THEN 3
       WHEN MONTHS='April' THEN 4 WHEN MONTHS='May' THEN 5 WHEN MONTHS='June' THEN 6
       WHEN MONTHS='July' THEN 7 WHEN MONTHS='August' THEN 8 WHEN MONTHS='September' THEN 9
       WHEN MONTHS='October' THEN 10 WHEN MONTHS='November' THEN 11 WHEN MONTHS='December' THEN
 12
  END;


   SELECT TOP 3 BRANDS, SUM(QUANTITY) AS Total_Qty
 FROM FMCG
 WHERE YEARS IN (2018,2019)
  AND COUNTRIES IN ('Senegal','Ivory Coast','Togo','Benin','Cameroon')
 GROUP BY BRANDS
 ORDER BY Total_Qty DESC;


 SELECT TOP 2 BRANDS, SUM(QUANTITY) AS Total_Qty
 FROM FMCG
 WHERE COUNTRIES = 'Ghana'
 GROUP BY BRANDS
 ORDER BY Total_Qty DESC;


  SELECT YEARS, BRANDS, SUM(QUANTITY) AS Total_Qty, SUM(PROFIT) AS Total_Profit
 FROM FMCG
 WHERE COUNTRIES = 'Nigeria'
 GROUP BY YEARS, BRANDS
 ORDER BY YEARS, Total_Qty DESC;


 SELECT TOP 1 BRANDS, SUM(QUANTITY) AS Total_Qty
 FROM FMCG
 WHERE YEARS IN (2018,2019)
  AND COUNTRIES IN ('Nigeria','Ghana','Sierra Leone','Liberia','Gambia')
  AND LOWER(BRANDS) LIKE '%malt%'
 GROUP BY BRANDS
 ORDER BY Total_Qty DESC;


  SELECT BRANDS, SUM(QUANTITY) AS Total_Qty
 FROM FMCG
 WHERE COUNTRIES = 'Nigeria' AND YEARS = 2019
 GROUP BY BRANDS
 ORDER BY Total_Qty DESC;


  SELECT BRANDS, SUM(QUANTITY) AS Total_Qty
 FROM FMCG
 WHERE COUNTRIES = 'Nigeria' AND YEARS = 2019
 GROUP BY BRANDS
 ORDER BY Total_Qty DESC;


 SELECT TOP 1 BRANDS, SUM(QUANTITY) AS Total_Qty
 FROM FMCG
 WHERE COUNTRIES = 'Nigeria' AND LOWER(REPLACE(REGION,' ','')) LIKE '%south%'
 GROUP BY BRANDS
 ORDER BY Total_Qty DESC;



 SELECT YEARS, SUM(QUANTITY) AS Qty_By_Year
 FROM FMCG
 WHERE COUNTRIES = 'Nigeria'
 GROUP BY YEARS
 ORDER BY YEARS;
 SELECT SUM(QUANTITY) AS Total_Qty_Nigeria FROM FMCG WHERE COUNTRIES = 'Nigeria';

 
 SELECT REGION, SUM(QUANTITY) AS Total_Qty
 FROM FMCG
 WHERE COUNTRIES = 'Nigeria' AND LOWER(BRANDS) LIKE '%budweiser%'
 GROUP BY REGION
 ORDER BY Total_Qty DESC;
 


 SELECT REGION, SUM(QUANTITY) AS Total_Qty, SUM(PROFIT) AS Total_Profit
 FROM FMCG
 WHERE COUNTRIES = 'Nigeria' AND LOWER(BRANDS) LIKE '%budweiser%' AND YEARS = 2019
 GROUP BY REGION
 ORDER BY Total_Qty DESC;
 


 SELECT TOP 1 COUNTRIES, SUM(QUANTITY) AS Total_Qty
 FROM FMCG
 GROUP BY COUNTRIES
 ORDER BY Total_Qty DESC;



 SELECT TOP 1 SALES_REP, SUM(PROFIT) AS Rep_Profit, SUM(QUANTITY) AS Rep_Qty
 FROM FMCG
 WHERE COUNTRIES = 'Senegal' AND LOWER(BRANDS) LIKE '%budweiser%'
 GROUP BY SALES_REP
 ORDER BY Rep_Profit DESC;


 SELECT TOP 1 COUNTRIES, SUM(PROFIT) AS Q4_Profit
 FROM FMCG
 WHERE YEARS = 2019 AND MONTHS IN ('October','November','December')
 GROUP BY COUNTRIES
 ORDER BY Q4_Profit DESC;