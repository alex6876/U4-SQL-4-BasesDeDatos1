CREATE DATABASE IF NOT EXISTS ecommerce_3fn;
USE ecommerce_3fn;

CREATE TABLE Cliente (
    id_Cliente INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Correo VARCHAR(120) NOT NULL UNIQUE,
    Contrasena VARCHAR(100) NOT NULL,
    Dni VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE Direcciones (
    id_Direccion INT PRIMARY KEY,
    id_Cliente INT NOT NULL,
    Calle VARCHAR(100) NOT NULL,
    Numero VARCHAR(20) NOT NULL,
    Ciudad VARCHAR(80) NOT NULL,
    Provincia VARCHAR(80) NOT NULL,
    Codigo_postal VARCHAR(20),
    CONSTRAINT fk_direcciones_cliente
        FOREIGN KEY (id_Cliente) REFERENCES Cliente(id_Cliente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Categoria (
    id_Categoria INT PRIMARY KEY,
    Nombre VARCHAR(80) NOT NULL
);

CREATE TABLE Producto (
    SKU VARCHAR(30) PRIMARY KEY,
    Codigo VARCHAR(30) NOT NULL,
    Nombre VARCHAR(100) NOT NULL,
    Descripcion VARCHAR(180),
    Precio_Unitario DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL,
    id_Categoria INT NOT NULL,
    CONSTRAINT fk_producto_categoria
        FOREIGN KEY (id_Categoria) REFERENCES Categoria(id_Categoria)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Transportistas (
    CUIT VARCHAR(20) PRIMARY KEY,
    razon_social VARCHAR(100) NOT NULL,
    telefono_de_atencion VARCHAR(40),
    Numero_de_guia VARCHAR(30)
);

CREATE TABLE Pedido (
    Numero_de_orden INT PRIMARY KEY,
    id_Cliente INT NOT NULL,
    id_Direccion INT NOT NULL,
    CUIT VARCHAR(20) NOT NULL,
    Fecha DATE NOT NULL,
    Hora TIME NOT NULL,
    Estado_actual VARCHAR(40) NOT NULL,
    Monto_total DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (id_Cliente) REFERENCES Cliente(id_Cliente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_pedido_direccion
        FOREIGN KEY (id_Direccion) REFERENCES Direcciones(id_Direccion)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_pedido_transportista
        FOREIGN KEY (CUIT) REFERENCES Transportistas(CUIT)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Detalle_Pedido (
    Numero_de_orden INT NOT NULL,
    SKU VARCHAR(30) NOT NULL,
    Cantidad_Solicitada INT NOT NULL,
    Precio_Unitario DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (Numero_de_orden, SKU),
    CONSTRAINT fk_detalle_pedido_orden
        FOREIGN KEY (Numero_de_orden) REFERENCES Pedido(Numero_de_orden)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_detalle_pedido_producto
        FOREIGN KEY (SKU) REFERENCES Producto(SKU)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Cliente (id_Cliente, Nombre, Correo, Contrasena, Dni) VALUES
    (1, 'Carla Diaz', 'carla@mail.com', '8765254', '36111222'),
    (2, 'Diego Sosa', 'diego@mail.com', '3751231', '39444555');

INSERT INTO Direcciones (id_Direccion, id_Cliente, Calle, Numero, Ciudad, Provincia, Codigo_postal) VALUES
    (10, 1, 'Mitre', '200', 'Rivadavia', 'Mendoza', '5577'),
    (20, 2, 'San Juan', '88', 'San Martin', 'Mendoza', '5570');

INSERT INTO Categoria (id_Categoria, Nombre) VALUES
    (1, 'Perifericos'),
    (2, 'Hardware');

INSERT INTO Producto (SKU, Codigo, Nombre, Descripcion, Precio_Unitario, Stock, id_Categoria) VALUES
    ('SKU-1', 'COD-1', 'Mouse Gamer', 'Mouse optico RGB', 15000.00, 12, 1),
    ('SKU-3', 'COD-3', 'Auriculares USB', 'Auriculares con mic', 22000.00, 5, 1);

INSERT INTO Transportistas (CUIT, razon_social, telefono_de_atencion, Numero_de_guia) VALUES
    ('30-71122334-9', 'LogSur', '0800-555-1111', 'G-01');

INSERT INTO Pedido (Numero_de_orden, id_Cliente, id_Direccion, CUIT, Fecha, Hora, Estado_actual, Monto_total) VALUES
    (901, 1, 10, '30-71122334-9', '2026-03-02', '10:15:00', 'Entregado', 45000.00),
    (903, 2, 20, '30-71122334-9', '2026-03-05', '14:20:00', 'Confirmado', 22000.00);

INSERT INTO Detalle_Pedido (Numero_de_orden, SKU, Cantidad_Solicitada, Precio_Unitario) VALUES
    (901, 'SKU-1', 3, 15000.00),
    (903, 'SKU-3', 1, 22000.00);

SELECT * FROM Producto;

SELECT
    Numero_de_orden AS orden,
    Fecha AS fecha_pedido,
    Estado_actual AS estado,
    Monto_total
FROM Pedido;

SELECT DISTINCT Provincia
FROM Direcciones;

SELECT SKU, Nombre, Precio_Unitario, Stock
FROM Producto
WHERE Precio_Unitario >= 15000.00 AND Stock > 0;

SELECT id_Cliente, Nombre, Correo
FROM Cliente
WHERE Correo LIKE '%@mail.com';

SELECT Numero_de_orden, Fecha, Estado_actual, Monto_total
FROM Pedido
WHERE Estado_actual IS NOT NULL;

SELECT SKU, Nombre, Precio_Unitario, Stock
FROM Producto
ORDER BY Precio_Unitario DESC, Nombre ASC;

SELECT Numero_de_orden, Fecha, Hora, Monto_total
FROM Pedido
ORDER BY Fecha DESC, Hora DESC;

UPDATE Pedido
SET Estado_actual = 'Entregado'
WHERE Numero_de_orden = 903;

UPDATE Producto
SET Stock = Stock - 1
WHERE SKU = 'SKU-3';

DELETE FROM Detalle_Pedido
WHERE Numero_de_orden = 903 AND SKU = 'SKU-3';