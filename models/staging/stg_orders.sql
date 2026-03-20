select
    order_id,
    order_date,
    customer_id,
    product_category,
    country,
    quantity,
    unit_price,
    gross_amount
from {{ source('silver_layer', 'silver_orders') }}