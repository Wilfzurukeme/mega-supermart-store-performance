USE week3megasupermarkettask;

-- 2. Raw tables 
-- 2A. Create table
CREATE TABLE IF NOT EXISTS raw_stores (
    StoreID        VARCHAR(100),
    StoreName      VARCHAR(100),
    City           VARCHAR(100),
    Province       VARCHAR(100),
    BusinessUnit   VARCHAR(100),
    Division       VARCHAR(100),
    FloorAreaSqFt  DECIMAL (8,2),
    OpeningHour    TIME,
    ClosingHour    TIME
);

CREATE TABLE IF NOT EXISTS raw_transactions_2024 (
    TransactionID          VARCHAR(100),
    StoreID                VARCHAR(100),
    TransactionDateTime    DATE,
    TransactionType        VARCHAR(100),
    OriginalTransactionID  VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS raw_transactions_2025 LIKE raw_transactions_2024;

CREATE TABLE IF NOT EXISTS raw_lines_2024 (
    SalesLineID          VARCHAR(100),
    TransactionID        VARCHAR(100),
    ProductID            VARCHAR(100),
    Quantity             INT,
    UnitPriceCAD         DECIMAL(8, 2),
    DiscountAmountCAD    DECIMAL(8, 2),
    UnitCostAtSaleCAD    DECIMAL(8, 2),
    OriginalSalesLineID  VARCHAR(100)
);
CREATE TABLE IF NOT EXISTS raw_lines_2025 LIKE raw_lines_2024;

CREATE TABLE IF NOT EXISTS raw_footfall_2024 (
    StoreID          VARCHAR(100),
    ObservationDate  DATE,
    HourOfDay        TIME,
    VisitorCount     INT
);
CREATE TABLE IF NOT EXISTS raw_footfall_2025 LIKE raw_footfall_2024;

SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;

-- Loading the store table.
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/week 3/Group_3_raw_files/Group_3/Stores.csv"
INTO TABLE raw_stores
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(StoreID,StoreName,City,Province,BusinessUnit,Division,FloorAreaSqFt,OpeningHour, ClosingHour);

-- 1. Empty the tables so rows are not loaded twice
TRUNCATE TABLE raw_transactions_2024;

-- 2. Let the raw tables hold the date and time exactly as they arrive
ALTER TABLE raw_transactions_2024 MODIFY TransactionDateTime VARCHAR(50);


-- Loading the 2024 transaction table.
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/week 3/Group_3_raw_files/Group_3/SalesTransactions2024.csv"
INTO TABLE raw_transactions_2024
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Loading the 2024 slaes line item table.
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/week 3/Group_3_raw_files/Group_3/SalesLineItems2024.csv"
INTO TABLE raw_lines_2024
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

ALTER TABLE raw_footfall_2024 MODIFY HourOfDay VARCHAR(20);
ALTER TABLE raw_footfall_2025 MODIFY HourOfDay VARCHAR(20);
ALTER TABLE raw_footfall_2024 MODIFY VisitorCount VARCHAR(20);
ALTER TABLE raw_footfall_2025 MODIFY VisitorCount VARCHAR(20);
-- Loading the 2024 footfall table.
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/week 3/Group_3_raw_files/Group_3/StoreFootfall2024.csv"
INTO TABLE raw_footfall_2024
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

TRUNCATE TABLE raw_transactions_2025;
ALTER TABLE raw_transactions_2025 MODIFY TransactionDateTime VARCHAR(50);
-- Loading the 2025 transaction table.
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/week 3/Group_3_raw_files/Group_3/SalesTransactions2025.csv"
INTO TABLE raw_transactions_2025
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Loading the 2025 slaes line item table.
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/week 3/Group_3_raw_files/Group_3/SalesLineItems2025.csv"
INTO TABLE raw_lines_2025
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Loading the 2025 footfall table.
LOAD DATA LOCAL INFILE
"C:/Users/user/OneDrive/Desktop/RDAMP Mentorship Program/week 3/Group_3_raw_files/Group_3/StoreFootfall2025.csv"
INTO TABLE raw_footfall_2025
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM raw_stores;
SELECT * FROM raw_footfall_2024;
SELECT * FROM raw_footfall_2025;
SELECT * FROM raw_lines_2024;
SELECT * FROM raw_lines_2025;
SELECT * FROM raw_transactions_2024;
SELECT * FROM raw_transactions_2025;
-- -------------------------------------------------------------------------------------------------------------------------------
-- this is the end of data importation

-- ------------------------------------------------------------------------------------------------
-- Data inspection
SELECT 'raw_stores' AS TableName, COUNT(*) AS TotalRecords
FROM raw_stores
UNION ALL
SELECT 'raw_transactions_2024', COUNT(*)
FROM raw_transactions_2024
UNION ALL
SELECT 'raw_transactions_2025', COUNT(*)
FROM raw_transactions_2025
UNION ALL
SELECT 'raw_lines_2024', COUNT(*)
FROM raw_lines_2024
UNION ALL
SELECT 'raw_lines_2025', COUNT(*)
FROM raw_lines_2025
UNION ALL
SELECT 'raw_footfall_2024', COUNT(*)
FROM raw_footfall_2024
UNION ALL
SELECT 'raw_footfall_2025', COUNT(*)
FROM raw_footfall_2025;

-- inspecting the data type
DESCRIBE raw_stores;
DESCRIBE raw_transactions_2024;
DESCRIBE raw_transactions_2025;
DESCRIBE raw_lines_2024;
DESCRIBE raw_lines_2025;
DESCRIBE raw_footfall_2024;
DESCRIBE raw_footfall_2025;

-- Create a corrected copy of the stores table
CREATE TABLE clean_stores (
    StoreID        VARCHAR(100),
    StoreName      VARCHAR(100),
    City           VARCHAR(100),
    Province       VARCHAR(100),
    BusinessUnit   VARCHAR(100),
    Division       VARCHAR(100),
    FloorAreaSqFt  DECIMAL(8,2),
    OpeningHour    TINYINT,
    ClosingHour    TINYINT
);

INSERT INTO clean_stores (StoreID,StoreName,City,Province,BusinessUnit,Division,FloorAreaSqFt,OpeningHour,ClosingHour
)
SELECT StoreID,StoreName,City,Province,BusinessUnit,Division,FloorAreaSqFt,8,20
FROM raw_stores;

SELECT *
FROM clean_stores;

SELECT
    TransactionDateTime,
    STR_TO_DATE(TransactionDateTime, '%Y-%m-%d %H:%i:%s') AS ConvertedDateTime
FROM raw_transactions_2024
LIMIT 10;
-- Addressing data type issues, altering all the tables and modiying all the columns with wrong data type
ALTER TABLE raw_transactions_2024
MODIFY COLUMN TransactionDateTime DATETIME;
ALTER TABLE raw_transactions_2025
MODIFY COLUMN TransactionDateTime DATETIME;

SELECT VisitorCount
FROM raw_footfall_2024
WHERE VisitorCount IS NOT NULL
AND TRIM(VisitorCount) NOT REGEXP '^[0-9]+$'
LIMIT 10;

ALTER TABLE raw_footfall_2024
MODIFY COLUMN VisitorCount INT;
ALTER TABLE raw_footfall_2025
MODIFY COLUMN VisitorCount INT;

-- Changing HourofDay from time data type to probaly int data type
TRUNCATE TABLE raw_footfall_2024;
TRUNCATE TABLE raw_footfall_2025;

ALTER TABLE raw_footfall_2024
MODIFY COLUMN HourOfDay TINYINT;

-- droping the extra column created earlier
ALTER TABLE raw_footfall_2024
DROP COLUMN HourOfDay_new;

-- Changing HourofDay from time data type to probaly int data type
ALTER TABLE raw_footfall_2025
MODIFY COLUMN HourOfDay TINYINT;
-- -------------------------------------------------------------------------------------------------------
-- END OF DATA TYPE INSPECTION AND CORRECTION
-- -----------------------------------------------------------------------------------------------------------
-- Checking for missing values in STORE tables
SELECT
    COUNT(*) AS TotalRecords,
    SUM(StoreID IS NULL) AS Missing_StoreID,
    SUM(StoreName IS NULL) AS Missing_StoreName,
    SUM(City IS NULL) AS Missing_City,
    SUM(Province IS NULL) AS Missing_Province,
    SUM(BusinessUnit IS NULL) AS Missing_BusinessUnit,
    SUM(Division IS NULL) AS Missing_Division,
    SUM(FloorAreaSqFt IS NULL) AS Missing_FloorAreaSqFt,
    SUM(OpeningHour IS NULL) AS Missing_OpeningHour,
    SUM(ClosingHour IS NULL) AS Missing_ClosingHour
FROM raw_stores;

-- CHECKING FOR MISSING VALUES IN 2024 TRANSACTION TABLE
SELECT
    COUNT(*),
    SUM(TransactionID IS NULL),
    SUM(StoreID IS NULL),
    SUM(TransactionDateTime IS NULL),
    SUM(TransactionType IS NULL),
    SUM(OriginalTransactionID IS NULL)
FROM raw_transactions_2024;

-- CHECKING FOR MISSING VALUES IN 2025 TRANSACTION TABLE
SELECT
    COUNT(*),
    SUM(TransactionID IS NULL),
    SUM(StoreID IS NULL),
    SUM(TransactionDateTime IS NULL),
    SUM(TransactionType IS NULL),
    SUM(OriginalTransactionID IS NULL)
FROM raw_transactions_2025;

-- CHECKING FOR MISSING VALUES IN 2024 SALE LINE TABLE
SELECT
    COUNT(*),
    SUM(SalesLineID IS NULL),
    SUM(TransactionID IS NULL),
    SUM(ProductID IS NULL),
    SUM(Quantity IS NULL),
    SUM(UnitPriceCAD IS NULL),
    SUM(DiscountAmountCAD IS NULL),
    SUM(UnitCostAtSaleCAD IS NULL),
    SUM(OriginalSalesLineID IS NULL)
FROM raw_lines_2024;

-- CHECKING FOR MISSING VALUES IN 2025 SALE LINE TABLE
SELECT
    COUNT(*),
    SUM(SalesLineID IS NULL),
    SUM(TransactionID IS NULL),
    SUM(ProductID IS NULL),
    SUM(Quantity IS NULL),
    SUM(UnitPriceCAD IS NULL),
    SUM(DiscountAmountCAD IS NULL),
    SUM(UnitCostAtSaleCAD IS NULL),
    SUM(OriginalSalesLineID IS NULL)
FROM raw_lines_2025;

-- CHECKING FOR MISSING VALUES IN 2024 FOOTFALL TABLE
SELECT
    COUNT(*),
    SUM(StoreID IS NULL),
    SUM(ObservationDate IS NULL),
    SUM(HourOfDay IS NULL),
    SUM(VisitorCount IS NULL)
FROM raw_footfall_2024;

-- CHECKING FOR MISSING VALUES IN 2024 FOOTFALL TABLE
SELECT
    COUNT(*),
    SUM(StoreID IS NULL),
    SUM(ObservationDate IS NULL),
    SUM(HourOfDay IS NULL),
    SUM(VisitorCount IS NULL)
FROM raw_footfall_2025;
-- ------------------------------------------------------------------------------------------------
-- At the end, there were no recorded missing values


-- CHECKING FOR DUPLICATE VALUES in STORE TABLE
SELECT
    StoreID,
    COUNT(*) AS Occurrences
FROM raw_stores
GROUP BY StoreID
HAVING COUNT(*) > 1;

-- CHECKING FOR DUPLICATE VALUES in FOOTFALL 2024 TABLE
SELECT
    StoreID,
ObservationDate,
HourOfDay,
VisitorCount,
    COUNT(*) AS Occurrences
FROM raw_footfall_2024
GROUP BY StoreID, ObservationDate, HourOfDay, VisitorCount
HAVING COUNT(*) > 1;

-- CHECKING FOR DUPLICATE VALUES in FOOTFALL 2025 TABLE
SELECT
    StoreID,
ObservationDate,
HourOfDay,
    COUNT(*) AS Occurrences
FROM raw_footfall_2025
GROUP BY StoreID, ObservationDate, HourOfDay
HAVING COUNT(*) > 1;

-- Checking what rows were duplicated
SELECT *
FROM raw_footfall_2025
WHERE
    (StoreID = 'ST02'
     AND ObservationDate = '2025-02-13'
     AND VisitorCount = 91)

OR
    (StoreID = 'ST02'
     AND ObservationDate = '2025-06-26'
     AND VisitorCount = 108)

OR
    (StoreID = 'ST02'
     AND ObservationDate = '2025-11-07'
     AND VisitorCount = 64)

ORDER BY ObservationDate, HourOfDay;

-- CHECKING FOR DUPLICATE VALUES in 2024 SALES LINE TABLE
SELECT SalesLineID,
    COUNT(*) AS Occurrences
FROM raw_lines_2024
GROUP BY SalesLineID
HAVING COUNT(*) > 1;

-- CHECKING FOR DUPLICATE VALUES in 2025 SALES LINE TABLE
SELECT SalesLineID,
    COUNT(*) AS Occurrences
FROM raw_lines_2025
GROUP BY SalesLineID
HAVING COUNT(*) > 1;

-- CHECKING FOR DUPLICATE VALUES in 2024 SALES TRANSACTION TABLE
SELECT TransactionID,
    COUNT(*) AS Occurrences
FROM raw_transactions_2024
GROUP BY TransactionID
HAVING COUNT(*) > 1;

-- CHECKING FOR DUPLICATE VALUES in 2024 SALES TRANSACTION TABLE
SELECT TransactionID,
    COUNT(*) AS Occurrences
FROM raw_transactions_2025
GROUP BY TransactionID
HAVING COUNT(*) > 1;

-- creating a copy of the clean 2025 footfall data set 
CREATE TABLE clean_footfall_2025
LIKE raw_footfall_2025;

INSERT INTO clean_footfall_2025
(StoreID, ObservationDate, HourOfDay, VisitorCount)

SELECT DISTINCT
    StoreID,
    ObservationDate,
    HourOfDay,
    VisitorCount
FROM raw_footfall_2025;
SELECT StoreID, ObservationDate, HourOfDay, COUNT(*)
FROM clean_footfall_2025
GROUP BY StoreID, ObservationDate, HourOfDay
HAVING COUNT(*) > 1;

-- creating clean table for 2024 store footfall
CREATE TABLE clean_footfall_2024
LIKE raw_footfall_2024;

INSERT INTO clean_footfall_2024
(StoreID, ObservationDate, HourOfDay, VisitorCount)

SELECT DISTINCT
    StoreID,
    ObservationDate,
    HourOfDay,
    VisitorCount
FROM raw_footfall_2024;

-- Check the other tables for invalid values
SELECT
    MIN(Quantity) AS MinQuantity,
    MAX(Quantity) AS MaxQuantity,
    MIN(UnitPriceCAD) AS MinUnitPrice,
    MIN(DiscountAmountCAD) AS MinDiscount,
    MIN(UnitCostAtSaleCAD) AS MinUnitCost
FROM raw_lines_2024;

SELECT *
FROM raw_lines_2024
WHERE DiscountAmountCAD < 0
ORDER BY DiscountAmountCAD
LIMIT 10;

-- Check whether negative discounts occur only on returned items.
SELECT
    Quantity,
    COUNT(*) AS RecordCount,
    MIN(DiscountAmountCAD) AS MinDiscount,
    MAX(DiscountAmountCAD) AS MaxDiscount
FROM raw_lines_2024
WHERE DiscountAmountCAD < 0
GROUP BY Quantity;

-- Check negative discounts in 2025
SELECT
    Quantity,
    COUNT(*) AS RecordCount,
    MIN(DiscountAmountCAD) AS MinDiscount,
    MAX(DiscountAmountCAD) AS MaxDiscount
FROM raw_lines_2025
WHERE DiscountAmountCAD < 0
GROUP BY Quantity;

-- Check whether any quantities are zero
SELECT COUNT(*) AS ZeroQuantityRecords
FROM raw_lines_2024
WHERE Quantity = 0;

SELECT COUNT(*) AS ZeroQuantityRecords
FROM raw_lines_2025
WHERE Quantity = 0;

-- Check for negative unit prices
SELECT COUNT(*) AS NegativeUnitPriceRecords
FROM raw_lines_2024
WHERE UnitPriceCAD < 0;

SELECT COUNT(*) AS NegativeUnitPriceRecords
FROM raw_lines_2025
WHERE UnitPriceCAD < 0;

-- Check for negative cost prices
SELECT COUNT(*) AS NegativeUnitCostRecords
FROM raw_lines_2024
WHERE UnitCostAtSaleCAD < 0;

SELECT COUNT(*) AS NegativeUnitCostRecords
FROM raw_lines_2025
WHERE UnitCostAtSaleCAD < 0;

-- Check for negative discount amounts on ordinary sales
SELECT COUNT(*) AS NegativeDiscountOnSales
FROM raw_lines_2024
WHERE DiscountAmountCAD < 0
AND Quantity > 0;

-- Check for zero-visitor records
SELECT
    COUNT(CASE WHEN VisitorCount = 0 THEN 1 END) AS ZeroVisitorRecords,
    COUNT(CASE WHEN VisitorCount IS NULL THEN 1 END) AS NullVisitorRecords
FROM raw_footfall_2024;

SELECT
    COUNT(CASE WHEN VisitorCount = 0 THEN 1 END) AS ZeroVisitorRecords,
    COUNT(CASE WHEN VisitorCount IS NULL THEN 1 END) AS NullVisitorRecords
FROM raw_footfall_2025;

SELECT *
FROM raw_footfall_2025
WHERE VisitorCount = 0;

SELECT *
FROM raw_footfall_2025
WHERE StoreID = 'ST10'
AND VisitorCount = 0;

-- Check the corresponding sales ( that is knowing if day with zero footfall had sales)
SELECT
    TransactionID,
    StoreID,
    TransactionDateTime,
    TransactionType
FROM raw_transactions_2025
WHERE StoreID = 'ST10'
AND DATE(TransactionDateTime) IN (
    '2025-01-06',
    '2025-01-23',
    '2025-02-18'
)
ORDER BY TransactionDateTime;

SELECT
    StoreID,
    StoreName,
    OpeningHour,
    ClosingHour
FROM raw_stores
WHERE StoreID = 'ST10';

-- Checking for Negative visitor counts
SELECT
    '2024' AS DataYear,
    COUNT(*) AS NegativeVisitorRecords
FROM raw_footfall_2024
WHERE VisitorCount < 0

UNION ALL

SELECT
    '2025' AS DataYear,
    COUNT(*) AS NegativeVisitorRecords
FROM raw_footfall_2025
WHERE VisitorCount < 0;

-- Hourly visitor records outside store operating hours
SELECT
    f.StoreID,
    s.StoreName,
    f.ObservationDate,
    f.HourOfDay,
    s.OpeningHour,
    s.ClosingHour
FROM clean_footfall_2024 f
JOIN clean_stores s
    ON f.StoreID = s.StoreID
WHERE f.HourOfDay < s.OpeningHour
   OR f.HourOfDay >= s.ClosingHour

UNION ALL

SELECT
    f.StoreID,
    s.StoreName,
    f.ObservationDate,
    f.HourOfDay,
    s.OpeningHour,
    s.ClosingHour
FROM clean_footfall_2025 f
JOIN clean_stores s
    ON f.StoreID = s.StoreID
WHERE f.HourOfDay < s.OpeningHour
   OR f.HourOfDay >= s.ClosingHour;
 -- THE END OF DATA IMPORTATION, PREPARATION AND INSPECTION
 -- -----------------------------------------------------------------------------------------------
 -- ------------------------------------------------------------------------------------------------
 
 -- STARTING THE ANALYSIS PROPERLY.



-- Calculating the Overall Netsales, netcost, gross profit, and grossprofit margin using CTE (Common Table Expression)
WITH AllSalesLines AS (
    SELECT
        TransactionID,
        Quantity,
        UnitPriceCAD,
        DiscountAmountCAD,
        UnitCostAtSaleCAD
    FROM raw_lines_2024

    UNION ALL

    SELECT
        TransactionID,
        Quantity,
        UnitPriceCAD,
        DiscountAmountCAD,
        UnitCostAtSaleCAD
    FROM raw_lines_2025
),

AllTransactions AS (
    SELECT
        TransactionID,
        StoreID
    FROM raw_transactions_2024

    UNION ALL

    SELECT
        TransactionID,
        StoreID
    FROM raw_transactions_2025
),

SalesMetrics AS (
    SELECT
        SUM(
            l.Quantity * l.UnitPriceCAD
            - l.DiscountAmountCAD
        ) AS NetSalesCAD,

        SUM(
            l.Quantity * l.UnitCostAtSaleCAD
        ) AS NetCostCAD

    FROM AllSalesLines l
    JOIN AllTransactions t
        ON l.TransactionID = t.TransactionID
)

SELECT
    ROUND(NetSalesCAD, 2) AS NetSalesCAD,
    ROUND(NetCostCAD, 2) AS NetCostCAD,

    ROUND(
        NetSalesCAD - NetCostCAD, 2
    ) AS GrossProfitCAD,

    ROUND(
        (NetSalesCAD - NetCostCAD)
        / NULLIF(NetSalesCAD, 0) * 100, 2
    ) AS GrossProfitMarginPercent

FROM SalesMetrics;
   
 -- Year-on-year sales performance  
  WITH AllSalesLines AS (
    SELECT
        '2024' AS SalesYear,
        TransactionID,
        Quantity,
        UnitPriceCAD,
        DiscountAmountCAD,
        UnitCostAtSaleCAD
    FROM raw_lines_2024

    UNION ALL

    SELECT
        '2025' AS SalesYear,
        TransactionID,
        Quantity,
        UnitPriceCAD,
        DiscountAmountCAD,
        UnitCostAtSaleCAD
    FROM raw_lines_2025
),

AllTransactions AS (
    SELECT
        '2024' AS SalesYear,
        TransactionID
    FROM raw_transactions_2024

    UNION ALL

    SELECT
        '2025' AS SalesYear,
        TransactionID
    FROM raw_transactions_2025
)

SELECT
    l.SalesYear,

    ROUND(
        SUM(l.Quantity * l.UnitPriceCAD - l.DiscountAmountCAD),
        2
    ) AS NetSalesCAD,

    ROUND(
        SUM(l.Quantity * l.UnitCostAtSaleCAD),
        2
    ) AS NetCostCAD,

    ROUND(
        SUM(
            l.Quantity * l.UnitPriceCAD
            - l.DiscountAmountCAD
            - l.Quantity * l.UnitCostAtSaleCAD
        ),
        2
    ) AS GrossProfitCAD,

    ROUND(
        SUM(
            l.Quantity * l.UnitPriceCAD
            - l.DiscountAmountCAD
            - l.Quantity * l.UnitCostAtSaleCAD
        )
        / NULLIF(
            SUM(l.Quantity * l.UnitPriceCAD - l.DiscountAmountCAD),
            0
        ) * 100,
        2
    ) AS GrossProfitMarginPercent

FROM AllSalesLines l

JOIN AllTransactions t
    ON l.TransactionID = t.TransactionID
    AND l.SalesYear = t.SalesYear

GROUP BY l.SalesYear
ORDER BY l.SalesYear; 

-- Sales year growth percentage

WITH YearlyPerformance AS (
    SELECT
        '2024' AS SalesYear,
        SUM(Quantity * UnitPriceCAD - DiscountAmountCAD) AS NetSales,
        SUM(Quantity * UnitCostAtSaleCAD) AS NetCost
    FROM raw_lines_2024

    UNION ALL

    SELECT
        '2025' AS SalesYear,
        SUM(Quantity * UnitPriceCAD - DiscountAmountCAD),
        SUM(Quantity * UnitCostAtSaleCAD)
    FROM raw_lines_2025
),

AnnualMetrics AS (
    SELECT
        SalesYear,
        NetSales,
        NetCost,
        NetSales - NetCost AS GrossProfit,
        (NetSales - NetCost) / NULLIF(NetSales, 0) * 100
            AS GrossProfitMargin
    FROM YearlyPerformance
)

SELECT
    ROUND(
        MAX(CASE WHEN SalesYear = '2024' THEN NetSales END), 2
    ) AS NetSales2024,

    ROUND(
        MAX(CASE WHEN SalesYear = '2025' THEN NetSales END), 2
    ) AS NetSales2025,

    ROUND(
        (
            MAX(CASE WHEN SalesYear = '2025' THEN NetSales END)
            - MAX(CASE WHEN SalesYear = '2024' THEN NetSales END)
        )
        / MAX(CASE WHEN SalesYear = '2024' THEN NetSales END) * 100,
        2
    ) AS NetSalesGrowthPercent

FROM AnnualMetrics;


WITH AllSalesLines AS (
    SELECT
        '2024' AS SalesYear,
        TransactionID,
        Quantity,
        UnitPriceCAD,
        DiscountAmountCAD,
        UnitCostAtSaleCAD
    FROM raw_lines_2024

    UNION ALL

    SELECT
        '2025' AS SalesYear,
        TransactionID,
        Quantity,
        UnitPriceCAD,
        DiscountAmountCAD,
        UnitCostAtSaleCAD
    FROM raw_lines_2025
),

AllTransactions AS (
    SELECT
        '2024' AS SalesYear,
        TransactionID,
        StoreID
    FROM raw_transactions_2024

    UNION ALL

    SELECT
        '2025' AS SalesYear,
        TransactionID,
        StoreID
    FROM raw_transactions_2025
),

StorePerformance AS (
    SELECT
        t.StoreID,
        s.StoreName,

        SUM(
            l.Quantity * l.UnitPriceCAD
            - l.DiscountAmountCAD
        ) AS NetSales,

        SUM(
            l.Quantity * l.UnitCostAtSaleCAD
        ) AS NetCost,

        SUM(
            l.Quantity * l.UnitPriceCAD
            - l.DiscountAmountCAD
            - l.Quantity * l.UnitCostAtSaleCAD
        ) AS GrossProfit

    FROM AllSalesLines l

    JOIN AllTransactions t
        ON l.TransactionID = t.TransactionID
        AND l.SalesYear = t.SalesYear

    JOIN clean_stores s
        ON t.StoreID = s.StoreID

    GROUP BY
        t.StoreID,
        s.StoreName
)

SELECT
    StoreID,
    StoreName,
    ROUND(NetSales, 2) AS NetSalesCAD,
    ROUND(NetCost, 2) AS NetCostCAD,
    ROUND(GrossProfit, 2) AS GrossProfitCAD,

    ROUND(
        GrossProfit / NULLIF(NetSales, 0) * 100,
        2
    ) AS GrossProfitMarginPercent,

    ROUND(
        NetSales / SUM(NetSales) OVER () * 100,
        2
    ) AS SalesContributionPercent

FROM StorePerformance
ORDER BY NetSales DESC;


-- COMBINING THE YEARS INTO ONE
-- Append the sales transaction tables

CREATE TABLE sales_transactions_combined AS
SELECT *
FROM raw_transactions_2024

UNION ALL

SELECT *
FROM raw_transactions_2025;

SELECT
    COUNT(*) AS TotalRecords,
    MIN(TransactionDateTime) AS FirstTransaction,
    MAX(TransactionDateTime) AS LastTransaction
FROM sales_transactions_combined;


USE week3megasupermarkettask;

CREATE TABLE sales_lines_combined AS
SELECT *
FROM raw_lines_2024
UNION ALL
SELECT *
FROM raw_lines_2025;

USE week3megasupermarkettask;

CREATE TABLE footfall_combined AS
SELECT *
FROM clean_footfall_2024
UNION ALL
SELECT *
FROM clean_footfall_2025;


-- Addressing business quetions

SELECT * FROM sales_lines_combined;
-- Checking the max and min of the quantity, price and discount
SELECT MIN(Quantity), 
	MIN(UnitPriceCAD), 
    MIN(DiscountAmountCAD), 
    MAX(Quantity),
    MAX(UnitPriceCAD),
    MAX(DiscountAmountCAD)
FROM sales_lines_combined;

-- Inspecting the negative values in quantity and discount column
SELECT sl.Quantity,sl.DiscountAmountCAD, st.TransactionType
FROM sales_lines_combined AS sl
JOIN sales_transactions_combined AS st
ON  sl.TransactionID = st.TransactionID
WHERE Quantity < 0 OR DiscountAmountCAD < 0;

-- Daily netsales, footfall, trasaction, purchase conversion

SHOW TABLES;

USE week3megasupermarkettask;

DESCRIBE sales_transactions_combined;

DESCRIBE sales_lines_combined;

DESCRIBE footfall_combined;

DESCRIBE clean_stores;

DESCRIBE store_day_sales_footfall;

USE week3megasupermarkettask;

-- 1. Inspect the existing daily summary
SELECT *
FROM store_day_sales_footfall
LIMIT 10;

-- 2. Find the transaction types in your database
SELECT
    TransactionType,
    COUNT(DISTINCT TransactionID) AS TotalTransactions
FROM sales_transactions_combined
GROUP BY TransactionType;

-- 3. Check the date range of the transactions
SELECT
    MIN(DATE(TransactionDateTime)) AS FirstTransactionDate,
    MAX(DATE(TransactionDateTime)) AS LastTransactionDate
FROM sales_transactions_combined;

-- 4. Check the date range of the footfall records
SELECT
    MIN(ObservationDate) AS FirstFootfallDate,
    MAX(ObservationDate) AS LastFootfallDate
FROM footfall_combined;




WITH calculated_sales AS (
    SELECT
        t.StoreID,
        DATE(t.TransactionDateTime) AS ObservationDate,
        SUM(
            (sl.Quantity * sl.UnitPriceCAD)
            - sl.DiscountAmountCAD
        ) AS CalculatedNetSalesCAD
    FROM sales_transactions_combined t
    JOIN sales_lines_combined sl
        ON t.TransactionID = sl.TransactionID
    GROUP BY
        t.StoreID,
        DATE(t.TransactionDateTime)
)

SELECT
    COUNT(*) AS TotalDaysCompared,
    SUM(
        CASE
            WHEN ABS(
                d.DailyNetSalesCAD - c.CalculatedNetSalesCAD
            ) > 0.01 THEN 1
            ELSE 0
        END
    ) AS DaysWithDifferences
FROM store_day_sales_footfall d
JOIN calculated_sales c
    ON d.StoreID = c.StoreID
    AND d.ObservationDate = c.ObservationDate;
    
    
CREATE TABLE daily_sales_footfall_analysis AS
SELECT
    d.StoreID,
    d.ObservationDate,
    d.DailyNetSalesCAD,
    d.DailyKnownVisitors,

    COALESCE(t.TotalTransactions, 0) AS TotalTransactions,

    CASE
        WHEN d.DailyKnownVisitors > 0
        THEN ROUND(
            COALESCE(t.TotalTransactions, 0)
            / d.DailyKnownVisitors * 100,
            2
        )
        ELSE NULL
    END AS PurchaseConversionProxy

FROM store_day_sales_footfall d

LEFT JOIN (
    SELECT
        StoreID,
        DATE(TransactionDateTime) AS TransactionDate,
        COUNT(DISTINCT TransactionID) AS TotalTransactions
    FROM sales_transactions_combined
    WHERE TransactionType = 'Sale'
    GROUP BY
        StoreID,
        DATE(TransactionDateTime)
) t
    ON d.StoreID = t.StoreID
    AND d.ObservationDate = t.TransactionDate;
    
SELECT *
FROM daily_sales_footfall_analysis
ORDER BY ObservationDate, StoreID
LIMIT 20;


CREATE TABLE hourly_footfall_analysis AS
SELECT
    StoreID,
    ObservationDate,
    HourOfDay,
    SUM(VisitorCount) AS HourlyFootfall
FROM footfall_combined
GROUP BY
    StoreID,
    ObservationDate,
    HourOfDay;

SELECT *
FROM hourly_footfall_analysis
ORDER BY ObservationDate, StoreID, HourOfDay
LIMIT 30;

SELECT
    'Daily Analysis' AS TableName,
    COUNT(*) AS TotalRecords
FROM daily_sales_footfall_analysis

UNION ALL

SELECT
    'Hourly Footfall' AS TableName,
    COUNT(*) AS TotalRecords
FROM hourly_footfall_analysis;

SELECT *
FROM daily_sales_footfall_analysis;

SELECT *
FROM hourly_footfall_analysis;

SELECT * FROM clean_stores;
