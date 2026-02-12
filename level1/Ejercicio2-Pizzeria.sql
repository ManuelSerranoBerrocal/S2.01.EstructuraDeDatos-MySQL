/*
Ejercicio 2 - Pizzería
Te han contratado para diseñar una web que permita hacer pedidos de comida a domicilio por Internet.
Ten en cuenta las siguientes indicaciones para modelar cómo sería la base de datos del proyecto:
Para cada cliente/a se almacena un identificador único y los siguientes datos:
•	Nombre
•	Apellidos
•	Dirección
•	Código postal
•	Localidad
•	Provincia
•	Número de teléfono
Una persona puede realizar muchos pedidos, pero un único pedido solo puede ser realizado por una única persona.
De cada pedido se almacena un identificador único y los siguientes datos:
•	Fecha/hora
•	Si el pedido es para reparto a domicilio o para recoger en tienda
•	La cantidad de productos seleccionados de cada tipo
•	El precio total
Un pedido puede constar de uno o varios productos.
Los productos pueden ser pizzas, hamburguesas y bebidas. De cada producto se almacena un identificador único y los siguientes datos:
•	Nombre
•	Descripción
•	Imagen
•	Precio
En el caso de las pizzas existen diversas categorías que pueden ir cambiando de nombre a lo largo del año.
Una pizza solo puede pertenecer a una categoría, pero una categoría puede tener muchas pizzas.
De cada categoría se almacena un identificador único y un nombre.
Un pedido es gestionado por una única tienda y una tienda puede gestionar muchos pedidos.
De cada tienda se almacena un identificador único y los siguientes datos:
•	Dirección
•	Código postal
•	Localidad
•	Provincia
En una tienda pueden trabajar muchos empleados/as y un/a empleado/a solo puede trabajar en una tienda.
De cada empleado/a se almacena un identificador único y los siguientes datos:
•	Nombre
•	Apellidos
•	NIF
•	Teléfono
Se indica si trabaja como cocinero/a o repartidor/a.
Para los pedidos de reparto a domicilio interesa guardar quién es el repartidor/a que realiza la entrega del pedido y la fecha/hora del momento de la entrega.

*/

-- Crear base de datos
CREATE DATABASE pizzeria;

USE pizzeria;

-- 1) TABLAS MAESTRAS (No dependen de nadie)

CREATE TABLE direccion (
    id_direccion INT AUTO_INCREMENT PRIMARY KEY,
    calle VARCHAR(200) NOT NULL,
    numero INT,
    piso VARCHAR(30),
    puerta VARCHAR(10),
    localidad VARCHAR(100),
    provincia VARCHAR(100),
    codigo_postal VARCHAR(20),
    pais VARCHAR(100)
);

CREATE TABLE tipo_empleado (
    id_tipo_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo VARCHAR(100) NOT NULL  -- cocinero, repartidor, recepcionista, etc.
);

CREATE TABLE tipo_producto (
    id_tipo_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo_producto VARCHAR(100) NOT NULL -- pizza, hamburguesa, bebida, etc.
);

CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL
);

-- 2) TABLAS PRINCIPALES (Dependen de las maestras)

CREATE TABLE tienda (
    id_tienda INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tienda VARCHAR(200) NOT NULL,
    direccion_id INT,
    FOREIGN KEY (direccion_id) REFERENCES direccion(id_direccion)
);

CREATE TABLE empleado (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    tienda_id INT NOT NULL,
    nombre_empleado VARCHAR(200),
    apellido_empleado VARCHAR(200),
    nif VARCHAR(50),
    telefono VARCHAR(20),
    direccion_id INT,
    tipo_empleado_id INT,
    FOREIGN KEY (tienda_id) REFERENCES tienda(id_tienda),
    FOREIGN KEY (direccion_id) REFERENCES direccion(id_direccion),
    FOREIGN KEY (tipo_empleado_id) REFERENCES tipo_empleado(id_tipo_empleado)
);

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre_cliente VARCHAR(200),
    apellidos VARCHAR(200),
    direccion_id INT,
    telefono VARCHAR(20),
    FOREIGN KEY (direccion_id) REFERENCES direccion(id_direccion)
);

CREATE TABLE producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(200),
    descripcion TEXT,
    imagen VARCHAR(255),
    precio_producto DECIMAL(10,2),
    tipo_producto_id INT,
    categoria_id INT,
    FOREIGN KEY (tipo_producto_id) REFERENCES tipo_producto(id_tipo_producto),
    FOREIGN KEY (categoria_id) REFERENCES categoria(id_categoria)
);

-- 3) TABLAS TRANSACCIONALES (Eventos)

CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    tienda_id INT NOT NULL,
    empleado_id INT,
    tipo_pedido VARCHAR(50),
    fecha DATETIME NOT NULL,
    precio_total_pedido DECIMAL(10,2),
    FOREIGN KEY (cliente_id) REFERENCES cliente(id_cliente),
    FOREIGN KEY (tienda_id) REFERENCES tienda(id_tienda),
    FOREIGN KEY (empleado_id) REFERENCES empleado(id_empleado)
);

-- 4) TABLAS DETALLE (Rompen relaciones N:N)
CREATE TABLE detalle_pedido (
    id_detalle_pedido INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2),
    FOREIGN KEY (pedido_id) REFERENCES pedido(id_pedido),
    FOREIGN KEY (producto_id) REFERENCES producto(id_producto)
);