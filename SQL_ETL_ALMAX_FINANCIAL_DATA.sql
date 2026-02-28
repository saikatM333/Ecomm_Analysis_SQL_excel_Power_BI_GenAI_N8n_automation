DROP TABLE IF EXISTS stg_supply_chain;

CREATE TABLE stg_supply_chain (
  "Type" text,
  "Days for shipping (real)" integer,
  "Days for shipment (scheduled)" integer,
  "Benefit per order" numeric,
  "Sales per customer" numeric,
  "Delivery Status" text,
  "Late_delivery_risk" integer,
  "Category Id" integer,
  "Category Name" text,
  "Customer City" text,
  "Customer Country" text,
  "Customer Email" text,
  "Customer Fname" text,
  "Customer Id" integer,
  "Customer Lname" text,
  "Customer Password" text,
  "Customer Segment" text,
  "Customer State" text,
  "Customer Street" text,
  "Customer Zipcode" text,
  "Department Id" integer,
  "Department Name" text,
  "Latitude" numeric,
  "Longitude" numeric,
  "Market" text,
  "Order City" text,
  "Order Country" text,
  "Order Customer Id" integer,
  "order date (DateOrders)" text,
  "Order Id" integer,
  "Order Item Cardprod Id" integer,
  "Order Item Discount" numeric,
  "Order Item Discount Rate" numeric,
  "Order Item Id" integer,
  "Order Item Product Price" numeric,
  "Order Item Profit Ratio" numeric,
  "Order Item Quantity" integer,
  "Sales" numeric,
  "Order Item Total" numeric,
  "Order Profit Per Order" numeric,
  "Order Region" text,
  "Order State" text,
  "Order Status" text,
  "Order Zipcode" text,
  "Product Card Id" integer,
  "Product Category Id" integer,
  "Product Description" text,
  "Product Image" text,
  "Product Name" text,
  "Product Price" numeric,
  "Product Status" integer,
  "shipping date (DateOrders)" text,
  "Shipping Mode" text
);

DROP TABLE IF EXISTS stg_access_logs;

CREATE TABLE stg_access_logs (
  "Product" text,
  "Category" text,
  "Date" text,
  "Month" text,
  "Hour" integer,
  "Department" text,
  "ip" text,
  "url" text
);

COPY stg_supply_chain
FROM 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\supplymentry_work\DataCoSupplyChainDataset (1).csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', QUOTE '"', ESCAPE '"');

COPY stg_access_logs
FROM 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\supplymentry_work\TokenizedAccessLogs (1).csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', QUOTE '"', ESCAPE '"');

select * from stg_supply_chain
select * from stg_access_logs

ALTER TABLE stg_supply_chain
ALTER COLUMN "order date (DateOrders)"
TYPE TIMESTAMP
USING TO_TIMESTAMP("order date (DateOrders)", 'MM-DD-YYYY HH24:MI:SS');

ALTER TABLE stg_supply_chain
ALTER COLUMN "shipping date (DateOrders)"
TYPE TIMESTAMP
USING TO_TIMESTAMP("shipping date (DateOrders)", 'MM-DD-YYYY HH24:MI:SS');

ALTER TABLE stg_access_logs
ALTER COLUMN "Date"
TYPE TIMESTAMP
USING TO_TIMESTAMP("Date", 'MM-DD-YYYY HH24:MI:SS');


--3
-- WITH ranked AS (
--   SELECT
--     ctid,
--     "Customer Id"  AS customer_id,
--     "Order Id"     AS order_id,
--     DENSE_RANK() OVER (
--       PARTITION BY "Customer Id"
--       ORDER BY "order date (DateOrders)" DESC NULLS LAST, "Order Id" DESC
--     ) AS dr
--   FROM stg_supply_chain
-- )
-- DELETE FROM stg_supply_chain
-- WHERE ctid IN (
--   SELECT ctid
--   FROM ranked
--   WHERE dr > 1
-- );
-- select * from stg_supply_chain;

-- --4

--Shipped but missing ship date (data error)
SELECT *
FROM stg_supply_chain
WHERE "Order Status" IN ('COMPLETE', 'CLOSED')
  AND "shipping date (DateOrders)" IS NULL;
--Unshipped and missing ship date (valid case)
SELECT *
FROM stg_supply_chain
WHERE "Order Status" IN (
  'PENDING',
  'PROCESSING',
  'ON_HOLD',
  'PENDING_PAYMENT',
  'PAYMENT_REVIEW'
)
AND "shipping date (DateOrders)" IS NULL;

--Transform Handling
ALTER TABLE stg_supply_chain
ADD COLUMN IF NOT EXISTS delivery_flag text;
UPDATE stg_supply_chain
SET delivery_flag =
  CASE
    WHEN "Order Status" IN ('COMPLETE','CLOSED')
         AND "shipping date (DateOrders)" IS NULL
      THEN 'Data Error'

    WHEN "Order Status" IN ('COMPLETE','CLOSED')
         AND "shipping date (DateOrders)" IS NOT NULL
      THEN 'Shipped'

    WHEN "Order Status" IN (
         'PENDING','PROCESSING','ON_HOLD',
         'PENDING_PAYMENT','PAYMENT_REVIEW'
      )
      THEN 'Not Shipped Yet'

    WHEN "Order Status" = 'CANCELED'
      THEN 'Canceled'

    ELSE 'Other'
  END;

--5
ALTER TABLE stg_supply_chain
ADD COLUMN IF NOT EXISTS shipping_delay integer;
UPDATE stg_supply_chain
SET shipping_delay =
    "Days for shipping (real)"
    - "Days for shipment (scheduled)";

--6
UPDATE stg_supply_chain
SET shipping_delay = NULL
WHERE
    "Days for shipping (real)" IS NULL
 OR "Days for shipment (scheduled)" IS NULL
 OR "Days for shipping (real)" < 0
 OR "Days for shipment (scheduled)" < 0;

--7
ALTER TABLE stg_supply_chain
ADD COLUMN IF NOT EXISTS delay_flag text;
UPDATE stg_supply_chain
SET delay_flag =
    CASE
        WHEN shipping_delay > 0 THEN 'Late'
        WHEN shipping_delay <= 0 THEN 'On Time'
        ELSE NULL
    END;

--8
CREATE OR REPLACE VIEW vw_sales_vs_views AS
WITH sales_data AS (
    SELECT
        LOWER(TRIM("Product Name")) AS product_key,
        SUM("Sales") AS total_sales,
        SUM("Order Item Quantity") AS total_units_sold,
        COUNT(DISTINCT "Order Id") AS total_orders
    FROM stg_supply_chain
    GROUP BY 1
),
view_data AS (
    SELECT
        LOWER(TRIM("Product")) AS product_key,
        COUNT(*) AS total_views
    FROM stg_access_logs
    GROUP BY 1
)
SELECT
    COALESCE(s.product_key, v.product_key) AS product_name,
    s.total_sales,
    s.total_units_sold,
    s.total_orders,
    v.total_views
FROM sales_data s
FULL OUTER JOIN view_data v
    ON s.product_key = v.product_key
ORDER BY total_sales DESC NULLS LAST;
SELECT * FROM vw_sales_vs_views
LIMIT 20;

--9
DROP TABLE IF EXISTS dw_supply_chain_clean;
CREATE TABLE dw_supply_chain_clean AS
SELECT
    "Order Id"                       AS order_id,
    "Order Item Id"                  AS order_item_id,
    "Customer Id"                    AS customer_id,
    "Customer Segment"               AS customer_segment,
    "order date (DateOrders)"        AS order_date,
    "shipping date (DateOrders)"     AS shipping_date,
    "Shipping Mode"                  AS shipping_mode,
    "Delivery Status"                AS delivery_status,
    delay_flag,
    shipping_delay,
    "Late_delivery_risk"             AS late_delivery_risk,
    "Category Id"                    AS category_id,
    "Category Name"                  AS category_name,
    "Product Card Id"                AS product_id,
    "Product Name"                   AS product_name,
    "Order Item Quantity"            AS quantity,
    "Order Item Product Price"       AS unit_price,
    "Order Item Discount"            AS discount,
    "Order Item Total"               AS order_total,
    "Sales"                          AS sales,
    "Order Profit Per Order"         AS order_profit,
    "Market"                         AS market,
    "Order Region"                   AS region,
    "Order Country"                  AS country,
    "Order City"                     AS city
FROM stg_supply_chain;

--export
copy dw_supply_chain_clean 
TO 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\cleaned_data\dw_supply_chain_clean.csv' 
WITH (FORMAT csv, HEADER true);
--verify
SELECT * 
FROM dw_supply_chain_clean
LIMIT 10;

--10

DROP TABLE IF EXISTS dw_access_logs_clean;

CREATE TABLE dw_access_logs_clean AS
SELECT
    DATE_TRUNC('day', "Date")::date      AS access_day,
    "Hour"                               AS access_hour,
    LOWER(TRIM("Product"))               AS product_name,
    "Category"                           AS category_name,
    "Department"                         AS department_name,
    COUNT(*)                             AS total_views,
    COUNT(DISTINCT "ip")                 AS unique_visitors
FROM stg_access_logs
GROUP BY 1,2,3,4,5;

--export
copy dw_access_logs_clean
TO 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\cleaned_data\dw_access_logs_clean.csv'
WITH (FORMAT csv, HEADER true);

--verify
SELECT *
FROM dw_access_logs_clean
ORDER BY access_day DESC, access_hour DESC
LIMIT 20;

--
--11
DROP TABLE IF EXISTS agg_sales_category;
CREATE TABLE agg_sales_category AS
SELECT
    "Category Name"                 AS category_name,
    SUM("Sales")                    AS total_sales,
    SUM("Order Item Quantity")      AS total_units_sold,
    COUNT(DISTINCT "Order Id")      AS total_orders,
    SUM("Order Profit Per Order")   AS total_profit
FROM stg_supply_chain
GROUP BY "Category Name"
ORDER BY total_sales DESC;
--verify
SELECT *
FROM agg_sales_category
LIMIT 20;

--12
DROP TABLE IF EXISTS agg_views_category;
CREATE TABLE agg_views_category AS
SELECT
    "Category"       AS category_name,
    COUNT(*)         AS total_views,
    COUNT(DISTINCT "ip") AS unique_visitors
FROM stg_access_logs
GROUP BY "Category"
ORDER BY total_views DESC;
--verify
SELECT *
FROM agg_views_category
LIMIT 20;

--13
DROP TABLE IF EXISTS high_risk_orders;
CREATE TABLE high_risk_orders AS
WITH p90 AS (
    SELECT
        percentile_cont(0.90) WITHIN GROUP (ORDER BY "Sales") AS sales_p90
    FROM stg_supply_chain
    WHERE "Sales" IS NOT NULL
)
SELECT sc.*
FROM stg_supply_chain sc
CROSS JOIN p90
WHERE sc."Late_delivery_risk" = 1
  AND sc."Sales" >= p90.sales_p90;
--View
SELECT
  COUNT(*) AS high_risk_count,
  MIN("Sales") AS min_sales_in_table,
  MAX("Sales") AS max_sales_in_table
FROM high_risk_orders;

--
--14
DROP TABLE IF EXISTS customer_loyalty;
CREATE TABLE customer_loyalty AS
SELECT
    "Customer Id" AS customer_id,  
    COUNT(DISTINCT "Order Id") AS total_orders,   
    AVG("Sales") AS avg_sales_per_order, 
    SUM("Sales") AS total_customer_sales,
    CASE 
        WHEN COUNT(DISTINCT "Order Id") > 5 THEN 'Loyal'
        ELSE 'Not Loyal'
    END AS loyalty_flag
FROM stg_supply_chain
GROUP BY "Customer Id";
--view
SELECT *
FROM customer_loyalty
ORDER BY total_orders DESC
LIMIT 20;

--
--15
DROP TABLE IF EXISTS top5_profit_orders;
CREATE TABLE top5_profit_orders AS
SELECT
    "Order Id"                AS order_id,
    "Order Item Id"           AS order_item_id,
    "Customer Id"             AS customer_id,
    "Product Name"            AS product_name,
    "Category Name"           AS category_name,
    "Order Item Total"        AS order_item_total,
    "Order Profit Per Order"  AS order_profit,
    ("Order Profit Per Order" / NULLIF("Order Item Total", 0))::numeric(12,6)
        AS profit_margin
FROM stg_supply_chain
WHERE "Order Item Total" IS NOT NULL
  AND "Order Item Total" <> 0
  AND "Order Profit Per Order" IS NOT NULL
ORDER BY profit_margin DESC
LIMIT 5;
--view
SELECT *
FROM top5_profit_orders;

CREATE TABLE dw_access_logs_clean_non_aggregation AS
SELECT
    DATE_TRUNC('day', "Date")::date AS access_day,
    "Hour"                          AS access_hour,
    LOWER(TRIM("Product"))          AS product_name,
    "Category"                      AS category_name,
    "Department"                   AS department_name,
    "ip",
    "url"
FROM stg_access_logs;

COPY dw_access_logs_clean_non_aggregation
TO 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\cleaned_data\dw_access_logs_clean_non_aggregation.csv'
WITH (FORMAT csv, HEADER true);

select * from stg_supply_chain

COPY vw_sales_vs_views
TO 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\cleaned_data\vw_sales_vs_views.csv'
WITH (FORMAT csv, HEADER true);

COPY agg_sales_category
TO 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\cleaned_data\agg_sales_category.csv'
WITH (FORMAT csv, HEADER true);

COPY agg_views_category
TO 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\cleaned_data\agg_views_category.csv'
WITH (FORMAT csv, HEADER true);

COPY high_risk_orders
TO 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\cleaned_data\high_risk_orders.csv'
WITH (FORMAT csv, HEADER true);

COPY customer_loyalty
TO 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\cleaned_data\customer_loyalty.csv'
WITH (FORMAT csv, HEADER true);

COPY top5_profit_orders
TO 'D:\AB\ALMAX\Data_Analyst_task\GroupProject_DA_03\week2\cleaned_data\top5_profit_orders.csv'
WITH (FORMAT csv, HEADER true);



