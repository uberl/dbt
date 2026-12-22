with
    payments as (select * from {{ ref("stg_stripe__payment") }}),
    orders as (select * from {{ ref("stg_jaffle_shop__orders") }}),
    final as (
        select sum(payments.amount) as total_amount, orders.order_id, orders.customer_id
        from orders
        left join payments using (order_id)
        group by orders.order_id, orders.customer_id
    )
select *
from final
