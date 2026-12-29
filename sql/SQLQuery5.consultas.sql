--  --Mostrar los clientes que hayan realizado más de 2 compras, indicando su identificador(razon social)
--y el número total de compras realizadas

select c.id_cliente, razon_social, count(v.id_cliente) as total_compras from cliente c       -- count(cuenta el numero de registros )
join venta v on c.id_cliente = v.id_cliente
group by c.id_cliente, c.razon_social
having count(v.id_cliente) > 2; 


-- Mostrar los medicamentos que hayan vendido más de 1500 unidades en total, indicando su identificador(nombre del medicamento)
--y la cantidad total vendida.
select m.id_medicamento, nombre_comercial, sum(d.cantidad) as total_venta from medicamento m    -- suma las cantidades vendidas
join detalle_venta d on m.id_medicamento = d.id_medicamento
group by m.id_medicamento, nombre_comercial
having sum(d.cantidad) > 1500


--Mostrar todas las ventas realizadas, incluyendo el identificador de la venta, la fecha, 
-- el nombre del cliente y metodo de pago(tranferencia y cheque).

select v.id_venta, cast(v.fecha_venta as date) as fecha, v.metodo_pago, c.razon_social as nombre_cliente from venta v 
join cliente c on v.id_cliente = c.id_cliente
where v.metodo_pago in ( 'transferencia', 'cheque')

-- Mostrar los medicamentos y sus respectivas categorías, incluyendo el nombre del medicamento y el nombre de su categoría.

select m.id_medicamento, c.id_categoria, m.nombre_comercial, c.nombre as nombre_categoria from medicamento m
join categoria c on c.id_categoria = m.id_categoria



-- Mostrar los medicamentos que nunca se han vendido, incluyendo su identificador(categoría) y nombre. 
select m.id_medicamento, c.id_categoria, m.nombre_comercial from medicamento m
left join categoria c on m.id_categoria = c.id_categoria
left join detalle_venta dv on m.id_medicamento = dv.id_medicamento
where dv.id_medicamento is null 


--Mostrar los pedidos realizados a los proveedores, incluyendo el nombre del proveedor, el compuesto solicitado,
--la cantidad y la fecha del pedido.

select p.id_pedido, pr.razon_social as nombre_proveedor, c.nombre_compuesto, dp.cantidad,
cast (fecha_pedido as date) as fecha_pedido from pedido p
join proveedor pr on p.id_proveedor = pr.id_proveedor
join detalle_pedido dp on p.id_pedido = dp.id_pedido
join compuesto c on c.id_compuesto = dp.id_compuesto


--  Calcular el importe total vendido de cada medicamento mediante una CTE y mostrar únicamente aquellos cuya 
--facturación acumulada supere los 2000 euros.

with venta_total as ( select id_medicamento, sum(cantidad) as total_vendido from detalle_venta
group by id_medicamento)

select m.nombre_comercial, vt.total_vendido from venta_total vt
join medicamento m on vt.id_medicamento = m.id_medicamento
where vt.total_vendido > 2000


-- Utilizar una CTE para calcular la cantidad total de compuestos solicitados a cada proveedor y mostrar los proveedores 
--que hayan suministrado más de 800 unidades.

-- creamos el cte que calacula la cantidad total 
with total_compuesto as (
select id_compuesto, sum(cantidad) as total from detalle_pedido 
group by id_compuesto)

--- usamos el cte creado para hacer las relaciones y mostrar los resultados 
select p.id_proveedor, razon_social as nombre_proveedor, tc.total from proveedor p 
join pedido pe on p.id_proveedor = pe.id_proveedor
join detalle_pedido dp on pe.id_pedido = dp.id_pedido
join total_compuesto tc on tc.id_compuesto = dp.id_compuesto
where tc.total > 800


-- Mostrar los medicamentos vendidos, indicando su nombre, la cantidad total vendida y una clasificación mediante RANK() 
--según las unidades vendidas, de mayor a menor.


select m.id_medicamento, m.nombre_comercial, sum(cantidad)as cantidad_vendida,
rank() over(order by sum(cantidad) desc) as ranking
from medicamento m 
join detalle_venta dv on dv.id_medicamento = m.id_medicamento 
group by m.id_medicamento,m.nombre_comercial;


-- Mostrar las ventas realizadas por cada empleado, incluyendo el identificador del empleado, la fecha de venta,
--el importe de cada venta y el total acumulado de ventas por empleado utilizando SUM() OVER (PARTITION BY ...).

select v.id_venta, p.id_empleado, cast(v.fecha_venta as date) as fecha,   -- el (cast.... as date) se usa para poder mostrar la fecha 
v.total, sum(total) over(partition by p.id_empleado) as total_acumulado_empleado from venta v 
join empleado p on v.id_empleado = p.id_empleado












-- creacion de la cte. 
WITH ventas_totales AS (
    SELECT
        id_medicamento,
        SUM(cantidad) AS total_unidades
    FROM detalle_venta
    GROUP BY id_medicamento -- aqui calculamos lo que queremos 
)
-- aqui estamos usando el cte que hemos creoado 
SELECT
    m.nombre,
    vt.total_unidades
FROM ventas_totales vt
JOIN medicamento m
    ON vt.id_medicamento = m.id_medicamento
WHERE vt.total_unidades > 10;