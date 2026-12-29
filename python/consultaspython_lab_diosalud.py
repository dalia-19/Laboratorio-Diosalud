import pyodbc
# ==================================================
# PROYECTO: LAB.DIOSALUD
# Conexión de Python con SQL Server mediante pyodbc
# Objetivo: ejecutar dos consultas SQL parametrizadas
# ==================================================

# 1. CONFIGURACIÓN DE LA CONEXIÓN
# Nombre del servidor y de la base de datos
servidor = r"DALIBOCHI\SQLEXPRESS"
base_datos = "lab.Diosalud"

# Inicializamos la variable de conexión
conexion = None
try:
    # 2. CONEXIÓN A SQL SERVER

    # Se utiliza autenticación integrada de Windows.
    conexion = pyodbc.connect(
        "DRIVER={ODBC Driver 18 for SQL Server};"
        f"SERVER={servidor};"
        f"DATABASE={base_datos};"
        "Trusted_Connection=yes;"
        "Encrypt=yes;"
        "TrustServerCertificate=yes;"
    )

    print("Conexión exitosa a la base de datos.")
    # Creamos un cursor para ejecutar consultas SQL

    cursor = conexion.cursor()
    # ==================================================
    # CONSULTA 1: CLIENTES CON MÁS DE 2 COMPRAS
    # ==================================================

    # Parámetro que establece el mínimo de compras
    minimo_compras = 2

    # Se relacionan las tablas cliente y venta.
    # COUNT calcula el número de compras por cliente.
    # HAVING filtra los clientes según el parámetro.

    consulta1 = """
SELECT
    c.id_cliente,
    (c.razon_social) as nombre_cliente,
    COUNT(v.id_venta) AS total_compras
FROM cliente c
INNER JOIN venta v
    ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente, c.razon_social
HAVING COUNT(v.id_venta) > ?
"""
# Ejecutamos la consulta pasando el parámetro
    # por separado, sin concatenarlo al SQL.
    cursor.execute(consulta1, (minimo_compras,))
    print("\nCLIENTES CON MÁS DE 2 COMPRAS")
    # Recuperamos y mostramos los resultados
        # PRIMERA CONSULTA
    for fila in cursor.fetchall():
        print(fila)

    # SEGUNDA CONSULTA
    # ==================================================
    # CONSULTA 2: MEDICAMENTOS CON MÁS DE 2000
    # UNIDADES VENDIDAS
    # ==================================================

    # Parámetro que establece el mínimo de unidades
    minimo_unidades = 2000
    # Se relacionan medicamento y detalle_venta.
    # SUM calcula las unidades vendidas por medicamento.
    # HAVING filtra según el parámetro establecido.
    consulta2 = """
    SELECT
        m.id_medicamento,
        m.nombre_comercial,
        SUM(dv.cantidad) AS unidades_vendidas
    FROM medicamento m
    INNER JOIN detalle_venta dv
        ON m.id_medicamento = dv.id_medicamento
    GROUP BY m.id_medicamento, m.nombre_comercial
    HAVING SUM(dv.cantidad) > ?
    """
    # Ejecutamos la segunda consulta parametrizada
    cursor.execute(consulta2, (minimo_unidades,))

    print("\nMEDICAMENTOS CON MÁS DE 2000 UNIDADES VENDIDAS")
    # Mostramos los medicamentos que cumplen la condición
    for fila in cursor.fetchall():
        print(fila)
         # ==================================================
    # CONSULTA 3: VENTAS SEGÚN EL MÉTODO DE PAGO
    # ==================================================

    # Parámetro para filtrar las ventas
    metodo_pago = "Transferencia"
    # Se relacionan las tablas venta y cliente.
    # WHERE filtra las ventas por el método de pago.
    consulta3 = """
    SELECT
        v.id_venta,
        v.fecha_venta,
        c.razon_social AS nombre_cliente,
        v.metodo_pago,
        v.total
    FROM venta v
    INNER JOIN cliente c
        ON v.id_cliente = c.id_cliente
    WHERE v.metodo_pago = ?
    """

    # Ejecutamos la consulta con el parámetro
    cursor.execute(consulta3, (metodo_pago,))

    print("\nVENTAS REALIZADAS POR TRANSFERENCIA")

    # Mostramos los resultados
    for fila in cursor.fetchall():
        id_venta = fila[0]
        fecha = fila[1].strftime("%d/%m/%Y")
        cliente = fila[2]
        metodo = fila[3]
        total = fila[4]

        print(f"{id_venta} | {fecha} | {cliente} | {metodo} | {total:.2f} €")
    # Cerramos el cursor después de las consultas
    cursor.close()

except pyodbc.Error as error:
     # Mostramos cualquier error relacionado con SQL Server
    print("Error:", error)

finally:
     # Cerramos la conexión para liberar recursos
    if conexion is not None:
        conexion.close()
        print("Conexión cerrada.")