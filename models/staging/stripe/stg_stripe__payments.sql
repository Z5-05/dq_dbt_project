select
    id as payment_id,
    orderid as order_id,
    paymentmethod as payment_method,
    amount as amount_cents

from {{ source('stripe', 'payment') }}
