# Comportamiento-de-los-clientes---ventas
clase power bi 2026 - saving files about customer behaivor



1.	Descripción general del proyecto
Este proyecto analiza el comportamiento de compra de los clientes utilizando datos transaccionales de 3.900 compras en diversas categorías de productos. El objetivo es obtener información clave sobre patrones de gasto, segmentos de clientes, preferencias de productos y comportamiento de suscripción para orientar decisiones empresariales estratégicas.

2.	Resumen del conjunto de datos

•	Filas: 3900
•	Columnas: 18
•	Variables clave:
	Datos demográficos del cliente (edad, género, ubicación, estado de la suscripción)
	Detalles de la compra (artículo adquirido, categoría, importe de la compra, temporada, talla, color)
	Comportamiento de compra (descuento aplicado, código promocional utilizado, compras anteriores, frecuencia de compra, valoración de la reseña, tipo de envío)
•	Datos faltantes: 37 valores en la columna de valoración de la reseña


3.	Análisis exploratorio de datos con Python
Comenzamos con la preparación y limpieza de datos en Python:

a)	Carga de datos: Se importó el conjunto de datos utilizando pandas.
b)	Exploración Inicial: Uso de df.info() y revisamos la estructura con .describe() para ver estadísticas generales


c)	Manejo de datos faltantes: Se verificaron los valores nulos y se imputaron los valores faltantes en la columna de Review Rating utilizando la calificación mediana de cada categoría de producto.

d)	Estandarización de columnas: Se renombraron las columnas a formato snake_case para una mejor legibilidad y documentación.


e)	Ingeniería de características:
o	Se creó la columna Grupo_Edad agrupando las edades de los clientes.
o	Se creó la columna purchase_frequency_days a partir de los datos de compra.
o	
f)	Verificación de consistencia de datos: Se verificó si discount_applied y promo_code_used eran redundantes; se eliminó promo_code_used.

g)	Integración de base de datos: Se conectó el script de Python a mssql server y se cargó el DataFrame limpio en la base de datos para su análisis con lenguaje SQL.


4.	Análisis de datos mediante SQL (transacciones comerciales)
Realizamos un análisis estructurado en PostgreSQL para responder a preguntas clave del negocio:

4.1. Ingresos por género.
Comparación de los ingresos totales generados por clientes hombres frente a mujeres.
select sexo ,sum(monto_de_compre) as Cantidad_Comprada
from cliente
group by sexo

--4.2 Usuarios de descuentos con alto gasto 
--Identificación de clientes que utilizaron descuentos pero cuyo gasto superó el importe medio de compra.

select idcliente,monto_de_compre
from cliente
where descuento_aplicado ='yes' and monto_de_compre>=(select avg(monto_de_compre) from cliente )

--4.3. Los 5 productos mejor valorados
--Identificación de los productos con las valoraciones medias más altas.

SELECT top 5 articulo_comprado,
       round(avg(cast(calificacion_del_cliente as decimal(10,2))),2) as Promedio_calificacion_del_producto
from cliente
group by articulo_comprado
order by avg(cast(calificacion_del_cliente as decimal(10,2))) desc
--4.4 Comparación de tipos de envío 
--Comparación de los importes medios de compra entre envíos estándar y exprés.
select tipo_de_envio,
 round(AVG(monto_de_compre),2) as Promedio_Monto_de_Compra
from cliente
where tipo_de_envio in ('Standard','Express')
group by  tipo_de_envio


