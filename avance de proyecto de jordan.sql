-- =============================================================
-- BASE DE DATOS: Tienda de Anime Online
-- =============================================================
DROP DATABASE IF EXISTS tienda_anime;
CREATE DATABASE tienda_anime;
USE tienda_anime;

-- =============================================================
-- 1) TABLAS
-- =============================================================

-- Tabla de categorías de productos anime
CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255)
);

-- Tabla de proveedores/distribuidores
CREATE TABLE proveedores (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    telefono VARCHAR(15),
    email VARCHAR(120) UNIQUE,
    fecha_registro DATE,
    empresa VARCHAR(150)
);

-- Relación muchos a muchos: proveedor - categoría
CREATE TABLE proveedor_categoria (
    id_proveedor INT,
    id_categoria INT,
    PRIMARY KEY (id_proveedor, id_categoria),
    FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor) ON DELETE CASCADE,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria) ON DELETE CASCADE
);

-- Tabla de clientes
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    telefono VARCHAR(15),
    email VARCHAR(120) UNIQUE,
    fecha_nacimiento DATE,
    direccion VARCHAR(255)
);

-- Tabla de almacenes/sucursales
CREATE TABLE almacenes (
    id_almacen INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    ubicacion VARCHAR(150),
    capacidad_max INT DEFAULT 1000
);

-- Tabla de productos
CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    id_categoria INT NOT NULL,
    id_almacen INT NOT NULL,
    anime_serie VARCHAR(100),
    fecha_lanzamiento DATE,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria),
    FOREIGN KEY (id_almacen) REFERENCES almacenes(id_almacen)
);

-- Tabla de usuarios (para login: clientes, empleados y admin)
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    rol ENUM('cliente','empleado','admin') NOT NULL,
    id_cliente INT NULL,
    id_proveedor INT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE CASCADE,
    FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor) ON DELETE CASCADE
);

-- Tabla de pedidos/órdenes
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    id_almacen INT NOT NULL,
    fecha_pedido DATE NOT NULL,
    hora_pedido TIME NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    estado ENUM('pendiente','procesando','enviado','entregado','cancelado') DEFAULT 'pendiente',
    notas VARCHAR(255),
    total DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    FOREIGN KEY (id_almacen) REFERENCES almacenes(id_almacen)
);

-- =============================================================
-- 2) DATOS DE EJEMPLO
-- =============================================================

INSERT INTO categorias (nombre, descripcion) VALUES
('Figuras','Figuras coleccionables y estatuas de anime'),
('Manga','Cómics japoneses y light novels'),
('Ropa','Camisetas, sudaderas y accesorios de anime'),
('Plushies','Peluches de personajes de anime'),
('Accesorios','Llaveros, pins, bolsas y otros accesorios'),
('Posters','Pósters y arte de anime');

INSERT INTO proveedores (nombre, apellidos, telefono, email, fecha_registro, empresa) VALUES
('Takeshi','Yamamoto Sato','5551112222','takeshi.yamamoto@animecorp.com','2020-01-15','Anime Corp'),
('Sakura','Tanaka Mori','5553334444','sakura.tanaka@otakushop.com','2019-03-22','Otaku Shop Ltd'),
('Hiroshi','Suzuki Ito','5555556666','hiroshi.suzuki@mangaworld.com','2021-06-10','Manga World'),
('Yuki','Watanabe Kato','5557778888','yuki.watanabe@figureland.com','2018-11-01','Figure Land'),
('Kenji','Nakamura Sato','5559990000','kenji.nakamura@cosplaycenter.com','2022-02-05','Cosplay Center');

INSERT INTO proveedor_categoria VALUES
(1,1),(1,6),(2,2),(2,3),(3,2),(4,1),(4,4),(5,3),(5,5);

INSERT INTO clientes (nombre, apellidos, telefono, email, fecha_nacimiento, direccion) VALUES
('Luis','González Martínez','5511112233','luis.otaku@gmail.com','1990-05-10','Calle Manga 123, Ciudad Anime'),
('Elena','Ramírez López','5522223344','elena.kawaii@gmail.com','1985-09-20','Av. Shibuya 456, Tokio Town'),
('Jorge','Fernández Ruiz','5533334455','jorge.senpai@gmail.com','2000-01-15','Barrio Akihabara 789, Neo Tokyo'),
('Paola','Sánchez García','5544445566','paola.chan@gmail.com','1995-12-30','Plaza Otome 321, Harajuku City'),
('Andrés','Morales Pérez','5555556677','andres.kun@gmail.com','1988-07-08','Distrito Mecha 654, Gundam Street');

INSERT INTO almacenes (nombre, ubicacion, capacidad_max) VALUES
('Almacén Centro','Centro Comercial Akiba - Piso 1',500),
('Almacén Norte','Plaza Manga Norte - Local 15',300),
('Almacén Sur','Centro Otaku Sur - Bodega A',800),
('Almacén Este','Mall Anime Este - Depósito 3',600),
('Almacén Oeste','Complex Kawaii Oeste - Zona B',400);

INSERT INTO productos (nombre, descripcion, precio, stock, id_categoria, id_almacen, anime_serie, fecha_lanzamiento) VALUES
('Figura Naruto Hokage','Figura de Naruto en versión Hokage de 25cm',89.99,15,1,1,'Naruto','2023-01-15'),
('Manga One Piece Vol.1','Primer volumen del manga de One Piece',12.50,50,2,2,'One Piece','2022-06-01'),
('Camiseta Attack on Titan','Camiseta con logo de Survey Corps',24.99,30,3,1,'Attack on Titan','2023-03-10'),
('Plushie Pikachu','Peluche de Pikachu de 30cm',19.99,25,4,3,'Pokémon','2023-02-20'),
('Llavero Death Note','Llavero del Death Note con cadena',8.99,100,5,4,'Death Note','2022-11-05'),
('Poster Demon Slayer','Poster de Tanjiro y Nezuko 60x40cm',15.99,40,6,5,'Demon Slayer','2023-01-30');

INSERT INTO usuarios (username,password,rol,id_cliente,id_proveedor) VALUES
('luis.gonzalez','1234','cliente',1,NULL),
('elena.ramirez','1234','cliente',2,NULL),
('jorge.fernandez','1234','cliente',3,NULL),
('paola.sanchez','1234','cliente',4,NULL),
('andres.morales','1234','cliente',5,NULL),
('takeshi.y','1234','empleado',NULL,1),
('sakura.t','1234','empleado',NULL,2),
('hiroshi.s','1234','empleado',NULL,3),
('yuki.w','1234','empleado',NULL,4),
('kenji.n','1234','empleado',NULL,5),
('admin','admin','admin',NULL,NULL);

INSERT INTO pedidos (id_cliente,id_producto,id_almacen,fecha_pedido,hora_pedido,cantidad,estado,notas,total) VALUES
(1,1,1,'2023-08-20','10:00:00',1,'procesando','Figura para colección',89.99),
(2,2,2,'2023-08-21','11:00:00',3,'pendiente','Quiero los primeros 3 volúmenes',37.50),
(3,4,3,'2023-08-22','09:30:00',2,'enviado','Regalo para hermana menor',39.98),
(4,5,4,'2023-08-23','12:00:00',5,'entregado','Llaveros para amigos',44.95),
(5,3,1,'2023-08-24','14:00:00',1,'cancelado','Cambié de opinión sobre la talla',24.99);

-- =============================================================
-- 3) FUNCIONES, PROCEDIMIENTOS Y TRIGGERS
-- =============================================================

DROP FUNCTION IF EXISTS fn_calcular_edad_cliente;
DROP FUNCTION IF EXISTS fn_calcular_valor_inventario;
DROP PROCEDURE IF EXISTS sp_ping;
DROP PROCEDURE IF EXISTS sp_realizar_pedido;
DROP TRIGGER IF EXISTS trg_actualizar_stock;

DELIMITER $$

-- Función para calcular edad de cliente
CREATE FUNCTION fn_calcular_edad_cliente(p_fecha_nac DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE edad INT;
    IF p_fecha_nac IS NULL THEN
        RETURN NULL;
    END IF;
    SET edad = TIMESTAMPDIFF(YEAR, p_fecha_nac, CURDATE());
    RETURN edad;
END $$

-- Función para calcular valor total del inventario por categoría
CREATE FUNCTION fn_calcular_valor_inventario(p_id_categoria INT)
RETURNS DECIMAL(12,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE valor_total DECIMAL(12,2) DEFAULT 0.00;
    
    SELECT IFNULL(SUM(precio * stock), 0.00) INTO valor_total
    FROM productos 
    WHERE id_categoria = p_id_categoria;
    
    RETURN valor_total;
END $$

-- Procedimiento simple para verificar conexión
CREATE PROCEDURE sp_ping()
BEGIN
    SELECT 'Tienda Anime Online' AS tienda, 'OK' AS status, NOW() AS server_time;
END $$

-- Procedimiento para realizar pedido (valida stock disponible)
CREATE PROCEDURE sp_realizar_pedido(
    IN  p_id_cliente INT,
    IN  p_id_producto INT,
    IN  p_cantidad INT,
    IN  p_notas VARCHAR(255),
    OUT p_id_pedido INT,
    OUT p_total DECIMAL(10,2)
)
BEGIN
    DECLARE v_stock_actual INT DEFAULT 0;
    DECLARE v_precio DECIMAL(10,2) DEFAULT 0.00;
    DECLARE v_id_almacen INT;

    -- Obtener información del producto
    SELECT stock, precio, id_almacen INTO v_stock_actual, v_precio, v_id_almacen
    FROM productos
    WHERE id_producto = p_id_producto;

    -- Validar stock disponible
    IF v_stock_actual < p_cantidad THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Stock insuficiente para realizar el pedido';
    END IF;

    -- Calcular total
    SET p_total = v_precio * p_cantidad;

    -- Crear pedido
    INSERT INTO pedidos(id_cliente,id_producto,id_almacen,fecha_pedido,hora_pedido,cantidad,estado,notas,total)
    VALUES(p_id_cliente,p_id_producto,v_id_almacen,CURDATE(),CURTIME(),p_cantidad,'pendiente',p_notas,p_total);

    SET p_id_pedido = LAST_INSERT_ID();

    -- Actualizar stock
    UPDATE productos 
    SET stock = stock - p_cantidad 
    WHERE id_producto = p_id_producto;
END $$

-- Trigger para log de cambios de stock
CREATE TRIGGER trg_actualizar_stock
AFTER UPDATE ON productos
FOR EACH ROW
BEGIN
    IF OLD.stock != NEW.stock THEN
        INSERT INTO stock_log (id_producto, stock_anterior, stock_nuevo, fecha_cambio)
        VALUES (NEW.id_producto, OLD.stock, NEW.stock, NOW());
    END IF;
END $$

DELIMITER ;

-- Tabla para log de cambios de stock (para el trigger)
CREATE TABLE stock_log (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT,
    stock_anterior INT,
    stock_nuevo INT,
    fecha_cambio DATETIME,
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- =============================================================
-- VISTAS ÚTILES
-- =============================================================

-- Vista de productos con información completa
CREATE VIEW v_productos_completa AS
SELECT 
    p.id_producto,
    p.nombre,
    p.descripcion,
    p.precio,
    p.stock,
    c.nombre AS categoria,
    a.nombre AS almacen,
    p.anime_serie,
    p.fecha_lanzamiento,
    (p.precio * p.stock) AS valor_inventario
FROM productos p
JOIN categorias c ON p.id_categoria = c.id_categoria
JOIN almacenes a ON p.id_almacen = a.id_almacen;

-- Vista de pedidos con detalles del cliente y producto
CREATE VIEW v_pedidos_detalle AS
SELECT 
    ped.id_pedido,
    CONCAT(cl.nombre, ' ', cl.apellidos) AS cliente,
    pr.nombre AS producto,
    pr.anime_serie,
    ped.cantidad,
    ped.total,
    ped.estado,
    ped.fecha_pedido,
    a.nombre AS almacen_origen
FROM pedidos ped
JOIN clientes cl ON ped.id_cliente = cl.id_cliente
JOIN productos pr ON ped.id_producto = pr.id_producto
JOIN almacenes a ON ped.id_almacen = a.id_almacen;

-- =============================================================
-- CONSULTAS DE EJEMPLO Y PRUEBAS
-- =============================================================

-- Mostrar todos los productos disponibles
-- SELECT * FROM v_productos_completa WHERE stock > 0;

-- Mostrar pedidos pendientes
-- SELECT * FROM v_pedidos_detalle WHERE estado = 'pendiente';

-- Calcular edad de clientes
-- SELECT nombre, apellidos, fn_calcular_edad_cliente(fecha_nacimiento) AS edad FROM clientes;

-- Calcular valor de inventario por categoría
-- SELECT nombre, fn_calcular_valor_inventario(id_categoria) AS valor_inventario FROM categorias;

-- Probar conexión
-- CALL sp_ping();

-- Realizar un pedido de ejemplo
-- CALL sp_realizar_pedido(1, 2, 2, 'Pedido de prueba', @nuevo_pedido, @total);
-- SELECT @nuevo_pedido AS pedido_id, @total AS total_pagado;

-- Captura 3: Ver todas las tablas
SHOW TABLES;

-- Captura 4: Estructura de productos  
DESCRIBE productos;

-- Captura 5: Estructura de pedidos
DESCRIBE pedidos;

-- Captura 6: Relaciones (en MySQL Workbench: Database → Reverse Engineer)



SELECT * FROM clientes;
SELECT * FROM pedidos;
SELECT * FROM categorias;
CALL sp_ping();

SELECT 
    nombre, 
    apellidos, 
    fecha_nacimiento,
    fn_calcular_edad_cliente(fecha_nacimiento) AS edad 
FROM clientes;

-- Captura 13: Ejecución de sp_realizar_pedido
CALL sp_realizar_pedido(1, 1, 2, 'Pedido de prueba', @pedido, @total);
SELECT @pedido AS pedido_id, @total AS total_pagado;

-- Captura 14: Tabla stock_log (después del pedido anterior)
SELECT * FROM stock_log;

-- Captura 15: Función valor inventario
SELECT nombre, fn_calcular_valor_inventario(id_categoria) AS valor_inventario FROM categorias;

-- Captura 16: Vista productos completa
SELECT * FROM v_productos_completa WHERE stock > 0;

-- Captura 17: Vista pedidos detalle
SELECT * FROM v_pedidos_detalle WHERE estado = 'pendiente';


-- Captura 18: Productos disponibles
SELECT * FROM v_productos_completa WHERE stock > 0;

-- Captura 19: Pedidos agrupados por estado
SELECT estado, COUNT(*) as cantidad FROM pedidos GROUP BY estado;

-- Captura 20: Clientes con edades
SELECT nombre, apellidos, fn_calcular_edad_cliente(fecha_nacimiento) AS edad FROM clientes;