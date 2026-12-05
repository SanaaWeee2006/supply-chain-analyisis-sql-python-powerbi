-- ============================================================
-- STEP 2: CREATE STAGING TABLE
-- staging table loads the CSV into database
-- ============================================================

USE SupplyChainDB;
GO

DROP TABLE IF EXISTS dbo.stg_supplychain;

CREATE TABLE dbo.stg_supplychain (
    payment_type              VARCHAR(50),
    days_shipping_real        INT,
    days_shipping_scheduled   INT,
    late_delivery_risk        INT,
    delivery_status           VARCHAR(50),
    shipping_mode             VARCHAR(50),
    order_region              VARCHAR(100),
    order_status              VARCHAR(50),
    order_id                  INT,
    order_item_id             INT,
    unit_price                FLOAT,
    order_qty                 INT,
    sales                     FLOAT,
    discount                  FLOAT,
    profit                    FLOAT,
    customer_city             VARCHAR(100),
    customer_country          VARCHAR(100),
    customer_segment          VARCHAR(50),
    customer_state            VARCHAR(100),
    department_name           VARCHAR(200),
    market                    VARCHAR(100),
    product_name              VARCHAR(100),
    category_name             VARCHAR(100),
    order_date                DATETIME,
    ship_date                 DATETIME,
    order_year                INT,
    order_month               INT,
    order_quarter             INT,
    order_dow                 VARCHAR(20),
    is_full_year              INT,
    is_on_time                INT,
    is_complete               INT,
    is_qty_fulfilled          INT,
    is_otif                   INT,
    is_sla_breach             INT,
    days_variance             INT,
    is_perfect_order          INT
);
GO

PRINT 'Staging table created — 37 columns ready for import';

-- ============================================================
-- STEP 3: BULK IMPORT CLEAN CSV INTO STAGING TABLE
-- BULK INSERT loads 172,765 cleaned rows in database.
-- ============================================================

BULK INSERT dbo.stg_supplychain
FROM 'C:\SQLData\Supply Chain Analysis\dataset\supplychain_cleaned.csv'
WITH (
    FIRSTROW        = 2,      
    FIELDTERMINATOR = ',',    
    ROWTERMINATOR   = '\n',   
    TABLOCK                   
);
GO

SELECT * FROM dbo.stg_supplychain WHERE order_id = '77202';

SELECT COUNT(*) FROM dbo.stg_supplychain
