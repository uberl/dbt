SELECT * RENAME (orderid AS order_id)
FROM {{ source('stripe', 'payment') }}