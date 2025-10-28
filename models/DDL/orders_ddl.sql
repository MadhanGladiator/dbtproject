create  or replace database newdb
CREATE OR REPLACE TABLE orders (
    order_id        INT AUTOINCREMENT PRIMARY KEY,
    customer_id     INT,
    order_date      DATE,
    status          STRING,
    total_amount    NUMBER(10,2),NEWDB.PUBLIC
    shipping_city   STRING,
    shipping_state  STRING,
    payment_method  STRING
);



INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_city, shipping_state, payment_method)
VALUES
(101, '2025-10-01', 'Shipped', 249.99, 'New York', 'NY', 'Credit Card'),
(102, '2025-10-02', 'Processing', 99.50, 'Los Angeles', 'CA', 'PayPal'),
(103, '2025-10-03', 'Delivered', 329.00, 'Chicago', 'IL', 'Debit Card'),
(104, '2025-10-04', 'Cancelled', 75.25, 'Houston', 'TX', 'Credit Card'),
(105, '2025-10-05', 'Shipped', 180.00, 'Phoenix', 'AZ', 'Credit Card'),
(106, '2025-10-06', 'Processing', 560.75, 'Philadelphia', 'PA', 'Bank Transfer'),
(107, '2025-10-07', 'Delivered', 42.10, 'San Antonio', 'TX', 'PayPal'),
(108, '2025-10-08', 'Delivered', 620.40, 'San Diego', 'CA', 'Credit Card'),
(109, '2025-10-09', 'Shipped', 90.90, 'Dallas', 'TX', 'Debit Card'),
(110, '2025-10-10', 'Delivered', 710.00, 'San Jose', 'CA', 'Credit Card'),
(111, '2025-10-11', 'Processing', 210.35, 'Austin', 'TX', 'PayPal'),
(112, '2025-10-12', 'Delivered', 115.75, 'Jacksonville', 'FL', 'Credit Card'),
(113, '2025-10-13', 'Cancelled', 67.99, 'Fort Worth', 'TX', 'Debit Card'),
(114, '2025-10-14', 'Shipped', 455.25, 'Columbus', 'OH', 'PayPal'),
(115, '2025-10-15', 'Delivered', 99.99, 'Charlotte', 'NC', 'Credit Card'),
(116, '2025-10-16', 'Processing', 289.49, 'San Francisco', 'CA', 'Bank Transfer'),
(117, '2025-10-17', 'Delivered', 150.00, 'Indianapolis', 'IN', 'Credit Card'),
(118, '2025-10-18', 'Shipped', 430.65, 'Seattle', 'WA', 'PayPal'),
(119, '2025-10-19', 'Delivered', 199.90, 'Denver', 'CO', 'Credit Card'),
(120, '2025-10-20', 'Processing', 80.20, 'Washington', 'DC', 'Debit Card');


select * from orders

create or replace role dbt_role;
create or replace user dbt_user identified by 'Dbttest@111';

grant usage on warehouse compute_wh to role dbt_role;


SHOW ROLES LIKE 'DBT_ROLE';
USE ROLE SECURITYADMIN;


SHOW USERS LIKE '%DBT%';
SHOW ROLES LIKE 'DBT_ROLE1';


CREATE ROLE DBT_ROLE;

-- Switch to an admin role
USE ROLE dbt_role;

NEWDB.DBT_MADHANGLADIATOR.MY_SECOND_DBT_MODELGRANT USAGE ON DATABASE NEWDB TO ROLE dbt_role;

-- Grant create schema privilege so dbt can make its own schema
GRANT CREATE SCHEMA ON DATABASE NEWDB TO ROLE dbt_role;

-- Optionally, grant usage on all future schemas (to read existing ones)
GRANT USAGE ON FUTURE SCHEMAS IN DATABASE NEWDB TO ROLE dbt_role;


CREATE OR REPLACE TABLE NEWDB.DBT_MADHANGLADIATOR.ORDERS 
CLONE NEWDB.PUBLIC.ORDERS;
show users

GRANT USAGE ON SCHEMA dbt_madhangladiator TO DBT_USER;
GRANT SELECT ON ALL TABLES IN SCHEMA dbt_madhangladiator TO DBT_USER;
GRANT SELECT ON ALL VIEWS IN SCHEMA dbt_madhangladiator TO DBT_USER;

GRANT ROLE accountadmin TO USER madha 
select * from dbt_madhangladiator.tables.orders
GRANT SELECT ON TABLE newdbt.NEWDB.DBT_MADHANGLADIATOR.orders TO ROLE accountadmin;

SELECT CURRENT_ROLE();
select current_user();


