with orders as (

    select * from {{ ref('stg_jaffle_shop__orders') }}

),

payments as (

    select
        order_id,
        sum(amount_cents) as amount_cents

    from {{ ref('stg_stripe__payments') }}

    group by 1

),

final as (

    select
        orders.order_id,
        orders.customer_id,
        coalesce(payments.amount_cents, 0) / 100.0 as amount

    from orders

    left join payments using (order_id)

)

select * from final
