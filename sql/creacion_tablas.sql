-- creo las tablas
--Tabla proveedor  
use [LAB.DIOSALUD]
go

CREATE TABLE proveedor(
id_proveedor INT IDENTITY(1,1) PRIMARY KEY,
razon_social VARCHAR(200) NOT NULL,
nif_proveedor VARCHAR(20)NOT NULL UNIQUE,
contacto VARCHAR (100) NOT NULL,
telefono VARCHAR(20) NOT NULL,
pais VARCHAR(50) NOT NULL,
direccion VARCHAR(280) NOT NULL,
mail VARCHAR(100) NOT NULL
);

--Tabla compuesto
CREATE TABLE compuesto(
id_compuesto INT IDENTITY(1,1) PRIMARY KEY,
nombre_compuesto VARCHAR(150) NOT NULL,
tipo VARCHAR(80) NOT NULL
);

--Tabla cliente
CREATE TABLE cliente(
id_cliente INT IDENTITY(1,1) PRIMARY KEY,
razon_social VARCHAR(200) NOT NULL,
nif_cliente VARCHAR(20) NOT NULL UNIQUE,
telefono VARCHAR(20) NOT NULL,
mail VARCHAR(100) NOT NULL,
direccion VARCHAR(280) NOT NULL,
fecha_registro DATE NOT NULL
);

--Tabla empleado
CREATE TABLE empleado(
id_empleado INT IDENTITY(1,1) PRIMARY KEY,
id_supervisor INT NULL,
nombre VARCHAR(50) NOT NULL,
apellido VARCHAR(90) NOT NULL,
dni VARCHAR(25) NOT NULL UNIQUE,
cargo VARCHAR(100) NOT NULL,
mail VARCHAR(100) NOT NULL,
telefono VARCHAR(20) NOT NULL,
salario DECIMAL(12,2) NOT NULL CHECK (salario >=0),
CONSTRAINT FK_empleado_supervisor FOREIGN KEY (id_empleado)
	REFERENCES empleado(id_empleado)
);
--Tabla categoria de medicamento
CREATE TABLE categoria (
id_categoria INT IDENTITY(1,1) PRIMARY KEY,
nombre VARCHAR(200) NOT NULL,
descripcion VARCHAR(250) NOT NULL,
OTC BIT
);

--Tabla pedido
CREATE TABLE pedido(
id_pedido INT IDENTITY(1,1) PRIMARY KEY,
id_proveedor INT NOT NULL,
fecha_pedido DATETIME2 NOT NULL DEFAULT GETDATE(),
fecha_recepcion DATE NOT NULL,
estado VARCHAR(50) NOT NULL
	CHECK (estado IN ('Pendiente','Enviado','Confirmado','En preparacion','Listo para despacho')),
total DECIMAL(12,2) NOT NULL,
CONSTRAINT FK_pedido_proveedor FOREIGN KEY (id_proveedor)
	REFERENCES proveedor(id_proveedor)
);

--Tabla detalle del pedido
CREATE TABLE detalle_pedido(
id_detalle_pedido INT IDENTITY(1,1) PRIMARY KEY,
id_pedido INT NOT NULL,
id_compuesto INT NOT NULL,
cantidad INT NOT NULL CHECK(cantidad>=0),
precio_compra DECIMAL(10,2) NOT NULL CHECK (precio_compra >=0),
subtotal DECIMAL(12,2) NOT NULL CHECK(subtotal>=0)
CONSTRAINT FK_pedido FOREIGN KEY(id_pedido)
	REFERENCES pedido(id_pedido),
CONSTRAINT FK_compuesto FOREIGN KEY(id_compuesto)
	REFERENCES compuesto(id_compuesto)
);

--Tabla medicamento
CREATE TABLE medicamento(
id_medicamento INT IDENTITY(1,1) PRIMARY KEY,
id_categoria INT NOT NULL,
nombre_comercial VARCHAR(200) NOT NULL,
principal_activo VARCHAR(200) NOT NULL,
precio DECIMAL(10,2) NOT NULL,
CONSTRAINT FK_medicamento_categoria FOREIGN KEY (id_categoria)
	REFERENCES categoria(id_categoria)
);

--Tabla venta
CREATE TABLE venta(
id_venta INT IDENTITY(1,1) PRIMARY KEY,
id_cliente INT NOT NULL,
id_empleado INT NOT NULL,
fecha_venta DATETIME2 NOT NULL DEFAULT GETDATE(),
metodo_pago VARCHAR(50) NOT NULL
	CHECK (metodo_pago IN ('Transferencia','Cheque','Linea de credito')), 
total DECIMAL(12,2) NOT NULL CHECK(total>=0),
--relacion foranea 
CONSTRAINT FK_id_cliente FOREIGN KEY(id_cliente)
	REFERENCES cliente(id_cliente),
CONSTRAINT FK_id_empleado FOREIGN KEY(id_empleado)
	REFERENCES empleado(id_empleado)
);

--Tabla detalle venta
CREATE TABLE detalle_venta(
id_detalle_venta INT IDENTITY(1,1) PRIMARY KEY,
id_venta INT,
id_medicamento INT,
cantidad INT NOT NULL CHECK(cantidad>=0),
precio_unitario DECIMAL(10,2) NOT NULL CHECK (precio_unitario >=0),
subtotal DECIMAL(12,2) NOT NULL CHECK(subtotal>=0),
-- relacion foranea medicamento-venta
CONSTRAINT FK_id_venta FOREIGN KEY(id_venta)
	REFERENCES venta(id_venta),
CONSTRAINT FK_id_medicamento FOREIGN KEY(id_medicamento)
	REFERENCES medicamento(id_medicamento)
);

CREATE TABLE lote (
    id_lote INT IDENTITY(1,1) PRIMARY KEY,
    id_medicamento INT NULL,
    id_compuesto INT NULL,
    codigo_lote VARCHAR(50) NOT NULL UNIQUE,
    cantidad INT NOT NULL DEFAULT 0 CHECK (cantidad >= 0),
    fecha_fabricacion DATE NULL,
    fecha_caducidad DATE NULL,
	-- Relacion foranea 
	CONSTRAINT FK_lote_medicamento FOREIGN KEY (id_medicamento)
        REFERENCES medicamento(id_medicamento),
    CONSTRAINT FK_lote_compuesto FOREIGN KEY (id_compuesto)
        REFERENCES compuesto(id_compuesto),
    CONSTRAINT CHK_lote_origen CHECK (id_medicamento IS NOT NULL OR id_compuesto IS NOT NULL)
	);

	--Tabla movimiento inventario
CREATE TABLE movimiento_inventario(
id_movimiento_inventario INT IDENTITY(1,1) PRIMARY KEY,
id_medicamento INT,
id_empleado INT,
id_lote INT,
fecha_movimiento DATETIME2 NOT NULL DEFAULT GETDATE(),
tipo_movimiento VARCHAR(20) NOT NULL,
cantidad INT NOT NULL,
observacion VARCHAR(200),
-- relacion foreanea 
CONSTRAINT FK_movinventario_medicamento FOREIGN KEY (id_medicamento)
	REFERENCES medicamento(id_medicamento),
CONSTRAINT FK_movinventario_empleado FOREIGN KEY (id_empleado)
	REFERENCES empleado(id_empleado),
CONSTRAINT FK_movinventario_lote FOREIGN KEY (id_lote)
	REFERENCES lote(id_lote)
	);
	go
