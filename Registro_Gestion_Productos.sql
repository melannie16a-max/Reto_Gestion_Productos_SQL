-- CREAMOS LA BASE DE DATOS Tienda_Productos
CREATE DATABASE IF NOT EXISTS Tienda_Productos;
USE Tienda_Productos;
-- creamos la tabla productos
CREATE TABLE IF NOT EXISTS productos(
	id  INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(70) NOT NULL,
    precio DECIMAL (10,2) NOT NULL DEFAULT 0,
    stock INT NOT NULL DEFAULT 0,
	PRIMARY KEY(id)
);
-- insertamos productos a la tabla
/*insert into productos (id,nombre,precio,stock) values
(1,"AUDIFONOS", 100.0000, 0),
(2,"FIBRA DE VIDRIO", 20.0000,  0),
(3,"CARGADOR", 50.0000, 0);*/


--  inserte un nuevo registro en la tabla productos
/*DELIMITER //
CREATE PROCEDURE Insertar_Producto(IN p_nombre varchar(70), IN p_Precio  decimal(10,2), IN p_Stock int )
begin
INSERT INTO productos(nombre, precio, stock) VALUES (p_nombre, p_precio, p_stock);
end//
DELIMITER ;
call Insertar_Producto ("FORRO", 30.000, 1);*/

--  actualizar el precio de un producto específico
/*DELIMITER //
CREATE PROCEDURE Actualizacion_Precio(IN P_id int ,IN  precio_nuevo decimal(10,2))
begin
update productos
set precio = precio_nuevo
where id = p_id;
end //
DELIMITER ;

call Actualizacion_Precio (1, 110.000);*/

-- listar los productos cuyo stock sea menor a un valor dado.
DELIMITER //
CREATE PROCEDURE Productos_Bajo_Stock(IN p_stock_minimo INT)
BEGIN
SELECT id, nombre, precio, stock
from productos 
where stock < p_stock_minimo;
END //
DELIMITER ;

call Productos_Bajo_Stock(1);