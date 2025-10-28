{{ config(
    materialized='table'
) }}

-- Source the raw orders table
WITH source AS (
    SELECT
        customer_id,
        order_date,
        status,
        total_amount,
        shipping_city,
        shipping_state,
        payment_method
    FROM newdb.public.orders
),

-- Clean and standardize the data
transformed AS (
    SELECT
        customer_id,
        CAST(order_date AS DATE) AS order_date,
        UPPER(status) AS order_status,
        ROUND(total_amount, 2) AS total_amount,
        INITCAP(shipping_city) AS shipping_city,
        UPPER(shipping_state) AS shipping_state,
        INITCAP(payment_method) AS payment_method,
        
        -- Derived columns for analytics
        DATE_TRUNC('month', order_date) AS order_month,
        CASE 
            WHEN status IN ('Delivered', 'Shipped') THEN 'Completed'
            WHEN status = 'Processing' THEN 'Pending'
            WHEN status = 'Cancelled' THEN 'Cancelled'
            ELSE 'Unknown'
        END AS fulfillment_category
    FROM source
)

SELECT * FROM transformed
