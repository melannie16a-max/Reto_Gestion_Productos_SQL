CREATE DATABASE IF NOT EXISTS Tienda_Productos;
USE Tienda_Productos;

-- Tabla principal de productos
CREATE TABLE IF NOT EXISTS productos (
    id INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(70) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    stock INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

-- Datos iniciales de prueba (3 primeros datos + dato 9)
INSERT INTO productos (id, nombre, precio, stock) VALUES
    (1, 'TECLADO MECANICO', 180.00, 2),
    (2, 'MOUSE INALAMBRICO', 75.00, 15),
    (3, 'CABLE HDMI', 25.00, 4),
    (9, 'MEMORIA USB 64GB', 45.00, 12)
ON DUPLICATE KEY UPDATE
    nombre = VALUES(nombre),
    precio = VALUES(precio),
    stock = VALUES(stock);

-- ============================================================================
-- 1. Procedimiento: Insertar_Producto
--    Inserta un nuevo producto con nombre, precio y stock inicial.

DROP PROCEDURE IF EXISTS Insertar_Producto;

DELIMITER //
CREATE PROCEDURE Insertar_Producto (
    IN p_nombre VARCHAR(70),
    IN p_precio DECIMAL(10, 2),
    IN p_stock INT
)
BEGIN
    INSERT INTO productos (nombre, precio, stock)
    VALUES (p_nombre, p_precio, p_stock);
END //
DELIMITER ;

-- Ejemplo de ejecución del procedimiento Insertar_Producto (dato 9)
CALL Insertar_Producto('MEMORIA USB 64GB', 45.00, 12);

-- ============================================================================
-- 2. Procedimiento: Actualizacion_Precio
--    Actualiza el precio de un producto específico según su ID.

DROP PROCEDURE IF EXISTS Actualizacion_Precio;

DELIMITER //
CREATE PROCEDURE Actualizacion_Precio (
    IN p_id INT,
    IN p_precio_nuevo DECIMAL(10, 2)
)
BEGIN
    UPDATE productos
    SET precio = p_precio_nuevo
    WHERE id = p_id;
END //
DELIMITER ;

-- Ejemplo de ejecución del procedimiento Actualizacion_Precio
CALL Actualizacion_Precio(1, 110.00);

-- ============================================================================
-- 3. Procedimiento: Productos_Bajo_Stock
--    Lista los productos cuyo stock sea menor al valor mínimo indicado.

DROP PROCEDURE IF EXISTS Productos_Bajo_Stock;

DELIMITER //
CREATE PROCEDURE Productos_Bajo_Stock (
    IN p_stock_minimo INT
)
BEGIN
    SELECT id, nombre, precio, stock
    FROM productos
    WHERE stock < p_stock_minimo;
END //
DELIMITER ;

-- Ejemplo de ejecución del procedimiento Productos_Bajo_Stock
CALL Productos_Bajo_Stock(5);