-- ====================================================
-- Sales Territory Analysis
-- Territory: Northeast
-- States: Maryland, Massachusetts, Maine, New Jersey
-- Regional Director: Micheal Jarvis
-- Analyst: Kendra Tyler

USE sample_sales;

-- Question 1: Total revenue and data range for Northeast
SELECT
SUM(ss.Sale_Amount) AS Total_Revenue,
MIN(ss.Transaction_Date) AS Start_Date,
MAX(ss.Transaction_Date) AS End_Date
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreID
WHERE sl.State IN ('Maryland', 'Massachusetts','Maine','New Jersey');

-- Question 2: Month by Month Revenue for Northeast
SELECT
DATE_FORMAT(ss.Transaction_Date, '%Y-%m') AS Month,
SUM(ss.Sale_Amount) AS Monthly_Revenue
FROM store_sales ss
JOIN store_locations sl on ss.Store_ID = sl.StoreID
WHERE sl.State IN ('Maryland', 'Massachusetts', 'Maine', 'New Jersey')
GROUP BY Month
ORDER BY Month;

-- Question 3: Northeast Vs Region Revenue Comparison
SELECT
m.Region,
SUM(ss.Sale_Amount) AS Total_Revenue
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
JOIN management m ON sl.State = m.State
GROUP BY m.Region
ORDER BY Total_Revenue DESC;

-- Question 4: Transactions per Month and Average
-- Transaction Size by Product Category
SELECT
YEAR(ss.Transaction_Date) AS Year,
MONTH(ss.Transaction_Date) AS Month,
p.Categoryid,
COUNT(ss.Sale_Amount) AS Num_Transactions,
AVG(ss.Sale_Amount) AS Avg_Transaction_Size
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
JOIN products p ON ss.Prod_Num = p.ProdNum
WHERE sl.State IN ('Maryland', 'Massachusetts', 'Maine', 'New Jersey')
GROUP BY YEAR(ss.Transaction_Date), MONTH(ss.Transaction_Date), p.Categoryid
ORDER BY Year,Month, p.Categoryid;

-- Question 5: Store Sales Performance Ranking
-- for Northeast Territory
SELECT 
sl.StoreLocation,
sl.State,
COUNT(ss.Sale_Amount) AS Num_Transactions,
SUM(ss.Sale_Amount) AS Total_Revenue,
AVG(ss.Sale_Amount) AS Avg_Sale,
RANK() OVER (ORDER BY SUM(ss.Sale_Amount) DESC) AS Revenue_Rank
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
WHERE sl.State IN ('Maryland', 'Massachusetts', 'Maine', 'New Jersey')
GROUP BY sl.StoreLocation, sl.State
Order BY Revenue_Rank;

-- Question6 6: Recommendations for Next Quarter
--
-- Based on my analysis of the Northeast territory
-- covering 2022-01-01 to 2025-12-31:
--
-- Total Northeast Revenue: $24,237,526.98
--
-- The #1 ranked store in teh North Harford, Maryland
-- with 69,530 transactions and $8,708,119.00 in 
-- total revenue, far excedding all other stores.
--
-- My recommendations is to focus sale attention on 
-- North Harford, Maryland ad it is the highest 
-- preforming store in the Northeast territroy.
--
-- I also recommend applying North Harford's Success
-- strategries to lower performing stores like 
-- South Portland and Orono, Maine to grow revenue.