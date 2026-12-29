# Base de datos para laboratorio farmacéutico (LAB.DIOSALUD)

Base de datos relacional en SQL Server para gestionar un laboratorio farmacéutico: medicamentos, compuestos (materias primas), proveedores, pedidos, ventas, lotes e inventario. Proyecto académico en equipo, 2026.

## Tecnologías
- SQL Server (T-SQL): JOIN, GROUP BY/HAVING, CTE y funciones de ventana (RANK, SUM OVER)
- Python y pyodbc para ejecutar consultas parametrizadas

## Estructura de la base de datos
La base de datos tiene **12 tablas**, con entre 18 y 141 registros de ejemplo cada una:

| Tabla | Descripción |
|---|---|
| `categoria` | Categorías de medicamentos |
| `medicamento` | Catálogo de medicamentos |
| `compuesto` | Compuestos o materias primas |
| `lote` | Lotes de fabricación de cada medicamento y compuesto, con código de lote, cantidad y fechas de fabricación y caducidad |
| `movimiento_inventario` | Entradas y salidas de stock por medicamento y lote, con fecha, cantidad, empleado responsable y observaciones |
| `proveedor` | Proveedores de compuestos |
| `pedido` | Pedidos a proveedores |
| `detalle_pedido` | Líneas de cada pedido (compuesto y cantidad) |
| `cliente` | Clientes (farmacias, hospitales, clínicas) |
| `empleado` | Empleados que realizan las ventas |
| `venta` | Ventas realizadas |
| `detalle_venta` | Líneas de cada venta (medicamento y cantidad) |

## Consultas SQL incluidas (10)
1. Pedidos a proveedores con proveedor, compuesto, cantidad y fecha (JOIN)
2. Medicamentos con su categoría (JOIN)
3. Medicamentos que nunca se han vendido (LEFT JOIN)
4. Ventas pagadas con transferencia o cheque (JOIN + WHERE)
5. Clientes con más de 2 compras (GROUP BY/HAVING)
6. Medicamentos con más de 1500 unidades vendidas (GROUP BY/HAVING)
7. Proveedores con compuestos de más de 800 unidades pedidas (CTE)
8. Medicamentos con más de 2000 unidades vendidas (CTE)
9. Ranking de medicamentos por unidades vendidas (RANK)
10. Total de ventas por empleado (SUM OVER PARTITION BY)

## Parte de Python
El script `conexion_lab.py` se conecta a SQL Server con **pyodbc** y ejecuta 3 consultas parametrizadas:
- Ventas según el método de pago
- Clientes con más de un número mínimo de compras
- Medicamentos con más de un mínimo de unidades vendidas

## Cómo ejecutarlo
1. Crear la base de datos `LAB.DIOSALUD` en SQL Server.
2. Ejecutar `sql/crear_tablas.sql` y después `sql/insertar_datos.sql`.
3. Ejecutar las consultas de `sql/consultas.sql`.
4. Instalar la librería: `pip install pyodbc`
5. En `python/conexion_lab.py`, cambiar `TU_SERVIDOR\SQLEXPRESS` por tu servidor.
6. Ejecutar: `python conexion_lab.py`

## Ejemplo de resultado
Medicamentos con más de 2000 unidades vendidas:

| Medicamento | Unidades |
|---|---|
| Loratadina DioSalud 10 mg Comprimidos | 3019 |
| Paracetamol DioSalud 500 mg Comprimidos | 2996 |
| Omeprazol DioSalud 20 mg Cápsulas Gastrorresistentes | 2468 |

## 👩‍💻 Mi contribución al proyecto

Aunque LAB.DIOSALUD fue presentado como un proyecto académico en equipo, asumí la responsabilidad del desarrollo técnico, realizando las siguientes tareas:

- **Diseño de la base de datos:** Diseño y creación de una base de datos relacional en SQL Server.
- **Implementación de tablas:** Creación de 12 tablas, definiendo claves primarias, claves foráneas y relaciones entre entidades.
- **Desarrollo de consultas SQL:** Elaboración de consultas para la gestión y el análisis de medicamentos, proveedores, pedidos, ventas e inventario.
- **Integración con Python:** Conexión de SQL Server con Python mediante `pyodbc` y ejecución de consultas parametrizadas.
- **Documentación técnica:** Elaboración de la documentación del proyecto, incluyendo la estructura de la base de datos, las consultas y su integración con Python.

## Autoría
Dalia Boñaho Bocochi, Emely Muñoz Paredes, proyecto académico en equipo, 2026.



