-- ======================================================================
-- BUILD STAR SCHEMA — DIMENSION TABLES
-- Splits flat data into organized lookup tables and assign keys.
-- ======================================================================

-- ──────────────────────────────────
--    dim_shipping: Shipping modes
-- ─────-────────────────────────────

DROP TABLE IF EXISTS dbo.dim_shipping;

CREATE TABLE dbo.dim_shipping (
    shipping_key  INT IDENTITY(1,1) PRIMARY KEY,
    shipping_mode VARCHAR(50) NOT NULL 
);

INSERT INTO dbo.dim_shipping (shipping_mode)
SELECT DISTINCT shipping_mode
FROM dbo.stg_supplychain
ORDER BY shipping_mode;

SELECT * FROM dbo.dim_shipping;

-- ──────────────────────────────────---
--    dim_region: Geographic locations
-- ─────-────────────────────────────---

DROP TABLE IF EXISTS dbo.dim_region;

CREATE TABLE dbo.dim_region (
    region_key   INT IDENTITY(1,1) PRIMARY KEY,
    order_region VARCHAR(100) NOT NULL,
    market       VARCHAR(100)
);

INSERT INTO dbo.dim_region (order_region, market)
SELECT DISTINCT
    order_region,
    market
FROM dbo.stg_supplychain
ORDER BY order_region;

SELECT * FROM dbo.dim_region;

-- ─────────────────────────────────────────
--     dim_geography 
-- ─────────────────────────────────────────

DROP TABLE IF EXISTS dbo.dim_geography;

CREATE TABLE dbo.dim_geography (
    geo_key          INT IDENTITY(1,1) PRIMARY KEY,
    customer_city    VARCHAR(100),
    customer_state   VARCHAR(100),
    customer_country VARCHAR(100)
);

INSERT INTO dbo.dim_geography (customer_city, customer_state, customer_country)
SELECT DISTINCT
    customer_city,
    customer_state,
    customer_country
FROM dbo.stg_supplychain
ORDER BY customer_country, customer_state, customer_city;

SELECT * FROM dbo.dim_geography;

-- ────────────────────────────
--    dim_product: Products
-- ────────────────────────────

DROP TABLE IF EXISTS dbo.dim_product;

CREATE TABLE dbo.dim_product (
    product_key     INT IDENTITY(1,1) PRIMARY KEY,
    product_name    VARCHAR(200) NOT NULL,
    category_name   VARCHAR(100),
    department_name VARCHAR(100)
);

INSERT INTO dbo.dim_product (product_name, category_name, department_name)
SELECT DISTINCT
    product_name,
    category_name,
    department_name
FROM dbo.stg_supplychain
ORDER BY product_name;

SELECT * FROM dbo.dim_product;

-- ─────────────────────────────────────────
--   dim_customer: Customer segment 
-- ─────────────────────────────────────────
DROP TABLE IF EXISTS dbo.dim_customer;

CREATE TABLE dbo.dim_customer (
    customer_key     INT IDENTITY(1,1) PRIMARY KEY,
    customer_segment VARCHAR(50) NOT NULL
);

INSERT INTO dbo.dim_customer (customer_segment)
SELECT DISTINCT customer_segment
FROM dbo.stg_supplychain
ORDER BY customer_segment;

SELECT * FROM dbo.dim_customer;

-- ─────────────────────────────────────────
--     dim_date: Calendar table
-- ─────────────────────────────────────────
DROP TABLE IF EXISTS dbo.dim_date;

CREATE TABLE dbo.dim_date (
    date_key        INT PRIMARY KEY,     
    full_date       DATE NOT NULL,
    year            INT,
    quarter         INT,
    month           INT,
    month_name      VARCHAR(20),
    week            INT,
    day_of_month    INT,
    day_name        VARCHAR(20),
    is_weekend      INT,
    is_full_year    INT                   
);

-- Generates one row per date from 2015-01-01 to 2018-02-03
WITH DateSeries AS (
    SELECT CAST('2015-01-01' AS DATE) AS dt
    UNION ALL
    SELECT DATEADD(DAY, 1, dt)
    FROM DateSeries
    WHERE dt < '2018-02-03'
)
INSERT INTO dbo.dim_date
SELECT
    CAST(FORMAT(dt, 'yyyyMMdd') AS INT)   AS date_key,
    dt                                    AS full_date,
    YEAR(dt)                              AS year,
    DATEPART(QUARTER, dt)                 AS quarter,
    MONTH(dt)                             AS month,
    DATENAME(MONTH, dt)                   AS month_name,
    DATEPART(WEEK, dt)                    AS week,
    DAY(dt)                               AS day_of_month,
    DATENAME(WEEKDAY, dt)                 AS day_name,
    CASE 
        WHEN DATEPART(WEEKDAY,dt) IN (1,7) THEN 1 ELSE 0 
    END AS is_weekend,
    CASE 
        WHEN YEAR(dt) IN (2015,2016,2017) THEN 1 ELSE 0 
    END AS is_full_year
FROM DateSeries
OPTION (MAXRECURSION 2000);  

SELECT * FROM dbo.dim_date;

