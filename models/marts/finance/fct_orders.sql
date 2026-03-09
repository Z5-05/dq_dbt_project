with orders as (

    select * from {{ ref('stg_jaffle_shop__orders') }}

),

payments as (

    select
        order_id,
        sum(amount) as amount

    from {{ ref('stg_stripe__payment') }}

    group by 1

),

final as (

    select
        orders.order_id,
        orders.customer_id,
        coalesce(payments.amount, 0) as amount

    from orders

    left join payments using (order_id)

)

select * from final
