/*
Ejercicio 1 - Óptica
Una óptica, llamada “Cul d'Ampolla”, quiere informatizar la gestión de clientes/as y ventas de gafas.
En primer lugar, la óptica quiere saber cuál es el proveedor de cada una de las gafas. En concreto quiere saber de cada proveedor:

El nombre, La dirección (calle, número, piso, puerta, ciudad, código postal y país), Teléfono, Fax, NIF.
La política de compras de la óptica se basa en que las gafas de una marca se comprarán a un único proveedor 
(de esta forma podrán obtener mejores precios), pero pueden comprar gafas de varias marcas a un mismo proveedor.
De las gafas se quiere saber:
La marca. La graduación de cada uno de los cristales. El tipo de montura (flotante, de pasta o metálica)
El color de la montura. El color de cada cristal. El precio. De los clientes/as se quiere almacenar:
El nombre, La dirección postal, El teléfono, El correo electrónico, La fecha de registro, Cuando llega un/a cliente/a 
nuevo/a, se debe almacenar el/la cliente/a que le ha recomendado el establecimiento (siempre que alguien se lo haya recomendado).
El sistema deberá indicar qué empleado/a ha vendido cada gafa. Define un período de tiempo de ventas.
*/

create database optica;

use optica;

-- 1) Tablas MAESTRAS (No dependen de nadie)

CREATE TABLE direccion (
	id_direccion INT AUTO_INCREMENT,
	calle VARCHAR(200) NOT NULL,
	numero INT,
	piso VARCHAR(30),
	puerta VARCHAR (10),
	ciudad VARCHAR(100),
	codigo_postal VARCHAR(20),
	pais VARCHAR(100),
	PRIMARY KEY (id_direccion)
);

CREATE TABLE proveedor (
	id_proveedor INT AUTO_INCREMENT,
	nombre_proveedor VARCHAR(200) NOT NULL,
	direccion_id INT NOT NULL,
	telefono VARCHAR(20),
	fax VARCHAR(50),
	NIF VARCHAR (20) NOT NULL,
	PRIMARY KEY (id_proveedor),
	FOREIGN KEY (direccion_id) REFERENCES direccion(id_direccion)
);

CREATE TABLE tipo_montura (
	id_tipo_montura INT AUTO_INCREMENT,
	nombre_montura VARCHAR (100) NOT NULL,
	PRIMARY KEY (id_tipo_montura)
);

CREATE TABLE cristal (
	id_cristal INT AUTO_INCREMENT,
	graduacion_izquierda DECIMAL (7,2) NOT NULL,
	graduacion_derecha DECIMAL (7,2) NOT NULL,
	color_cristal_izquierda VARCHAR (100) NOT NULL,
	color_cristal_derecha VARCHAR (100) NOT NULL,
	PRIMARY KEY (id_cristal)
);


-- 2) Tablas PRINCIPALES (Después de las tablas maestras)

CREATE TABLE marca (
	id_marca INT AUTO_INCREMENT,
	nombre_marca VARCHAR (200) NOT NULL,
	proveedor_id INT,
	PRIMARY KEY (id_marca),
	FOREIGN KEY (proveedor_id) REFERENCES proveedor(id_proveedor)
);

CREATE TABLE empleado (
	id_empleado INT AUTO_INCREMENT,
	nombre_empleado VARCHAR (200) NOT NULL,
	direccion_id INT,
	telefono VARCHAR (20),
	email VARCHAR (100),
	fecha_contrato DATE,
	PRIMARY KEY (id_empleado),
	FOREIGN KEY (direccion_id) REFERENCES direccion(id_direccion)
);

CREATE TABLE cliente (
	id_cliente INT AUTO_INCREMENT,
	nombre_cliente VARCHAR (200) NOT NULL, 
	direccion_id INT,
	telefono VARCHAR (20),
	email VARCHAR (100),
	fecha_registro DATE NOT NULL,
	cliente_recomendador_id INT,
    PRIMARY KEY (id_cliente),
    FOREIGN KEY (direccion_id) REFERENCES direccion(id_direccion),
    FOREIGN KEY (cliente_recomendador_id) REFERENCES cliente(id_cliente)
);

CREATE TABLE montura (
	id_montura INT AUTO_INCREMENT,
	tipo_montura_id INT NOT NULL,
	color_montura VARCHAR (100),
    PRIMARY KEY (id_montura),
    FOREIGN KEY (tipo_montura_id) REFERENCES tipo_montura(id_tipo_montura)
);

CREATE TABLE gafas (
	id_gafa INT AUTO_INCREMENT,
	marca_id INT NOT NULL,
	montura_id INT NOT NULL,
	cristal_id INT NOT NULL,
	precio DECIMAL (10,2),
	modelo VARCHAR (100),
    PRIMARY KEY (id_gafa),
    FOREIGN KEY (marca_id) REFERENCES marca(id_marca),
    FOREIGN KEY (montura_id) REFERENCES montura(id_montura),
    FOREIGN KEY (cristal_id) REFERENCES cristal(id_cristal)
);

-- 3) Tablas TRANSACCIONALES (Representan eventos)

CREATE TABLE venta (
	id_venta INT AUTO_INCREMENT,
	empleado_id INT NOT NULL,
	cliente_id INT,
	fecha_venta DATETIME NOT NULL,
    PRIMARY KEY (id_venta),
    FOREIGN KEY (empleado_id) REFERENCES empleado(id_empleado),
    FOREIGN KEY (cliente_id) REFERENCES cliente(id_cliente)
);

-- 4) Tablas DETALLE (Rompen relaciones N:N.)

CREATE TABLE detalle_venta (
id_detalle_venta INT AUTO_INCREMENT,
venta_id INT NOT NULL,
gafa_id INT NOT NULL,
cantidad INT NOT NULL,
precio_unitario DECIMAL (10,2) NOT NULL,
PRIMARY KEY (id_detalle_venta),
FOREIGN KEY (venta_id) REFERENCES venta(id_venta),
FOREIGN KEY (gafa_id) REFERENCES gafas(id_gafa)
);


-- ******** INSERTS *********

-- DIRECCIONES
INSERT INTO direccion (calle, numero, ciudad, codigo_postal, pais)
VALUES 
('Calle Mayor', 10, 'Barcelona', '08001', 'España'),
('Av Diagonal', 200, 'Barcelona', '08018', 'España'),
('Gran Via', 50, 'Madrid', '28001', 'España');

-- PROVEEDORES
INSERT INTO proveedor (nombre_proveedor, direccion_id, telefono, NIF)
VALUES
('Proveedor Vision SL', 1, '600111222', 'B12345678'),
('Optica Global SA', 2, '600333444', 'B87654321');

-- TIPO MONTURA
INSERT INTO tipo_montura (nombre_montura)
VALUES ('Pasta'), ('Metalica'), ('Flotante');

-- CRISTALES

INSERT INTO cristal (graduacion_izquierda, graduacion_derecha, color_cristal_izquierda, color_cristal_derecha)
VALUES
(1.25, 1.50, 'Transparente', 'Transparente'),
(2.00, 2.25, 'Azulado', 'Azulado');


-- MARCAS

INSERT INTO marca (nombre_marca, proveedor_id)
VALUES
('RayBan', 1),
('Oakley', 2);


-- EMPLEADOS

INSERT INTO empleado (nombre_empleado, direccion_id, telefono, email, fecha_contrato)
VALUES
('Juan Perez', 1, '600555666', 'juan@optica.com', '2022-01-01'),
('Maria Lopez', 2, '600777888', 'maria@optica.com', '2023-02-01');


-- CLIENTES

INSERT INTO cliente (nombre_cliente, direccion_id, telefono, email, fecha_registro)
VALUES
('Carlos Ruiz', 3, '600999000', 'carlos@mail.com', '2024-01-01'),
('Ana Torres', 1, '600111999', 'ana@mail.com', '2024-03-01');


-- MONTURAS

INSERT INTO montura (tipo_montura_id, color_montura)
VALUES
(1, 'Negro'),
(2, 'Plata');


-- GAFAS

INSERT INTO gafas (marca_id, montura_id, cristal_id, precio, modelo)
VALUES
(1, 1, 1, 150.00, 'RB Classic'),
(2, 2, 2, 220.00, 'Oak Sport');


-- VENTAS

INSERT INTO venta (empleado_id, cliente_id, fecha_venta)
VALUES
(1, 1, '2025-01-10 10:00:00'),
(2, 2, '2025-03-15 12:00:00');


-- DETALLE VENTA

INSERT INTO detalle_venta (venta_id, gafa_id, cantidad, precio_unitario)
VALUES
(1, 1, 2, 150),
(2, 2, 1, 220);
 



