
USE staging_jardineria;
GO

-- =============================================
-- PROCESO ETL: CARGA DE LAS OCHO TABLAS
-- ORIGEN: jardineria
-- DESTINO: staging_jardineria
-- =============================================

-- 1. OFICINA
TRUNCATE TABLE dbo.stg_oficina;
SET IDENTITY_INSERT dbo.stg_oficina ON;

INSERT INTO dbo.stg_oficina
(ID_oficina, Descripcion, ciudad, pais, region,
 codigo_postal, telefono, linea_direccion1, linea_direccion2)
SELECT
ID_oficina, Descripcion, ciudad, pais, region,
codigo_postal, telefono, linea_direccion1, linea_direccion2
FROM jardineria.dbo.oficina;

SET IDENTITY_INSERT dbo.stg_oficina OFF;
GO

-- 2. EMPLEADO
TRUNCATE TABLE dbo.stg_empleado;
SET IDENTITY_INSERT dbo.stg_empleado ON;

INSERT INTO dbo.stg_empleado
(ID_empleado, nombre, apellido1, apellido2, extension,
 email, ID_oficina, ID_jefe, puesto)
SELECT
ID_empleado, nombre, apellido1, apellido2, extension,
email, ID_oficina, ID_jefe, puesto
FROM jardineria.dbo.empleado;

SET IDENTITY_INSERT dbo.stg_empleado OFF;
GO

-- 3. CATEGORIA_PRODUCTO
TRUNCATE TABLE dbo.stg_categoria_producto;
SET IDENTITY_INSERT dbo.stg_categoria_producto ON;

INSERT INTO dbo.stg_categoria_producto
(Id_Categoria, Desc_Categoria, descripcion_texto,
 descripcion_html, imagen)
SELECT
Id_Categoria, Desc_Categoria, descripcion_texto,
descripcion_html, imagen
FROM jardineria.dbo.Categoria_producto;

SET IDENTITY_INSERT dbo.stg_categoria_producto OFF;
GO

-- 4. CLIENTE
TRUNCATE TABLE dbo.stg_cliente;
SET IDENTITY_INSERT dbo.stg_cliente ON;

INSERT INTO dbo.stg_cliente
(ID_cliente, nombre_cliente, nombre_contacto, apellido_contacto,
 telefono, fax, linea_direccion1, linea_direccion2, ciudad,
 region, pais, codigo_postal, ID_empleado_rep_ventas, limite_credito)
SELECT
ID_cliente, nombre_cliente, nombre_contacto, apellido_contacto,
telefono, fax, linea_direccion1, linea_direccion2, ciudad,
region, pais, codigo_postal, ID_empleado_rep_ventas, limite_credito
FROM jardineria.dbo.cliente;

SET IDENTITY_INSERT dbo.stg_cliente OFF;
GO

-- 5. PEDIDO
TRUNCATE TABLE dbo.stg_pedido;
SET IDENTITY_INSERT dbo.stg_pedido ON;

INSERT INTO dbo.stg_pedido
(ID_pedido, fecha_pedido, fecha_esperada, fecha_entrega,
 estado, comentarios, ID_cliente)
SELECT
ID_pedido, fecha_pedido, fecha_esperada, fecha_entrega,
estado, comentarios, ID_cliente
FROM jardineria.dbo.pedido;

SET IDENTITY_INSERT dbo.stg_pedido OFF;
GO

-- 6. PRODUCTO
TRUNCATE TABLE dbo.stg_producto;

INSERT INTO dbo.stg_producto
(ID_producto, CodigoProducto, nombre, Categoria, dimensiones,
 proveedor, descripcion, cantidad_en_stock, precio_venta, precio_proveedor)
SELECT
ID_producto, CodigoProducto, nombre, Categoria, dimensiones,
proveedor, descripcion, cantidad_en_stock, precio_venta, precio_proveedor
FROM jardineria.dbo.producto;
GO

-- 7. DETALLE_PEDIDO
TRUNCATE TABLE dbo.stg_detalle_pedido;

INSERT INTO dbo.stg_detalle_pedido
(ID_detalle_pedido, ID_pedido, ID_producto,
 cantidad, precio_unidad, numero_linea)
SELECT
ID_detalle_pedido, ID_pedido, ID_producto,
cantidad, precio_unidad, numero_linea
FROM jardineria.dbo.detalle_pedido;
GO

-- 8. PAGO
TRUNCATE TABLE dbo.stg_pago;

INSERT INTO dbo.stg_pago
(ID_pago, ID_cliente, forma_pago, id_transaccion, fecha_pago, total)
SELECT
ID_pago, ID_cliente, forma_pago, id_transaccion, fecha_pago, total
FROM jardineria.dbo.pago;
GO

-- =============================================
-- VALIDACION DE CANTIDADES CARGADAS
-- =============================================

SELECT 'oficina' AS tabla,
       (SELECT COUNT(*) FROM jardineria.dbo.oficina) AS origen,
       (SELECT COUNT(*) FROM dbo.stg_oficina) AS staging
UNION ALL
SELECT 'empleado',
       (SELECT COUNT(*) FROM jardineria.dbo.empleado),
       (SELECT COUNT(*) FROM dbo.stg_empleado)
UNION ALL
SELECT 'Categoria_producto',
       (SELECT COUNT(*) FROM jardineria.dbo.Categoria_producto),
       (SELECT COUNT(*) FROM dbo.stg_categoria_producto)
UNION ALL
SELECT 'cliente',
       (SELECT COUNT(*) FROM jardineria.dbo.cliente),
       (SELECT COUNT(*) FROM dbo.stg_cliente)
UNION ALL
SELECT 'pedido',
       (SELECT COUNT(*) FROM jardineria.dbo.pedido),
       (SELECT COUNT(*) FROM dbo.stg_pedido)
UNION ALL
SELECT 'producto',
       (SELECT COUNT(*) FROM jardineria.dbo.producto),
       (SELECT COUNT(*) FROM dbo.stg_producto)
UNION ALL
SELECT 'detalle_pedido',
       (SELECT COUNT(*) FROM jardineria.dbo.detalle_pedido),
       (SELECT COUNT(*) FROM dbo.stg_detalle_pedido)
UNION ALL
SELECT 'pago',
       (SELECT COUNT(*) FROM jardineria.dbo.pago),
       (SELECT COUNT(*) FROM dbo.stg_pago);
GO
