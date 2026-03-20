select
    country,
    product_category,
    count(distinct order_id) as total_orders,
    count(distinct customer_id) as total_customers,
    sum(quantity) as total_quantity,
    sum(gross_amount) as total_revenue,
    avg(gross_amount) as avg_order_value
from {{ ref('stg_orders') }}
group by 1, 2