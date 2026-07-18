-- pregunta 7

WITH tipo_cliente AS (
    SELECT customer_id,
           previous_purchases,
           CASE 
               WHEN previous_purchases = 1 THEN 'Nuevo'
               WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Recurrente'
               ELSE 'Leal'
           END AS segmento_cliente
    FROM customer
)

SELECT segmento_cliente, count (*) as 'numero de clientes'
from tipo_cliente
group by Segmento_cliente


--- pregunta 8


with cuentadearticulos as(
select category,
        item_purchased,
        count(customer_id) as total_de_pedidos,
        ROW_NUMBER() over(partition by category order by count(customer_id)desc) as ranking_de_productos -- partition es para q lo agrupe por categoria,-- row number agrega numero por cada catergoria
from customer
group by category, item_purchased) -- with create a table

select ranking_de_productos,category, item_purchased, total_de_pedidos
from cuentadearticulos
where ranking_de_productos <= 3


-- pregunta 9


select subscription_status,
        count(customer_id) as compras_recurrentes
from customer
where previous_purchases >5
group by subscription_status