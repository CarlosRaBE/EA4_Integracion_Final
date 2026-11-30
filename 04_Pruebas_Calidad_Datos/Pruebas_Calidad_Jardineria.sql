
/* =========================================================
   EA4 - PRUEBAS DE CALIDAD DE DATOS
   Proyecto: Jardinería
   Bases: jardineria, staging_jardineria, Jardineria_DM
   ========================================================= */

SET NOCOUNT ON;

PRINT 'INICIO DE PRUEBAS DE CALIDAD DE DATOS';

/* 1. VERIFICAR CANTIDAD DE REGISTROS EN ORIGEN */

USE jardineria;

SELECT 'oficina' AS tabla, COUNT(*) AS total_registros FROM oficina
UNION ALL
SELECT 'empleado', COUNT(*) FROM empleado
UNION ALL
SELECT 'Categoria_producto', COUNT(*) FROM Categoria_producto
UNION ALL
SELECT 'cliente', COUNT(*) FROM cliente
UNION ALL
SELECT 'pedido', COUNT(*) FROM pedido
UNION ALL
SELECT 'producto', COUNT(*) FROM producto
UNION ALL
SELECT 'detalle_pedido', COUNT(*) FROM detalle_pedido
UNION ALL
SELECT 'pago', COUNT(*) FROM pago;


/* 2. VERIFICAR REGISTROS DUPLICADOS */

SELECT ID_cliente, COUNT(*) AS repeticiones
FROM cliente
GROUP BY ID_cliente
HAVING COUNT(*) > 1;

SELECT ID_pedido, COUNT(*) AS repeticiones
FROM pedido
GROUP BY ID_pedido
HAVING COUNT(*) > 1;

SELECT ID_producto, COUNT(*) AS repeticiones
FROM producto
GROUP BY ID_producto
HAVING COUNT(*) > 1;


/* 3. VERIFICAR VALORES NULOS EN CAMPOS IMPORTANTES */

SELECT
    SUM(CASE WHEN ID_cliente IS NULL THEN 1 ELSE 0 END) AS clientes_sin_codigo
FROM cliente;

SELECT
    SUM(CASE WHEN ID_pedido IS NULL THEN 1 ELSE 0 END) AS pedidos_sin_codigo
FROM pedido;

SELECT
    SUM(CASE WHEN ID_producto IS NULL THEN 1 ELSE 0 END) AS productos_sin_codigo
FROM producto;

SELECT
    SUM(CASE WHEN cantidad IS NULL THEN 1 ELSE 0 END) AS detalles_sin_cantidad,
    SUM(CASE WHEN precio_unidad IS NULL THEN 1 ELSE 0 END) AS detalles_sin_precio
FROM detalle_pedido;


/* 4. VERIFICAR CANTIDADES Y PRECIOS NO VÁLIDOS */

SELECT *
FROM detalle_pedido
WHERE cantidad <= 0 OR precio_unidad <= 0;


/* 5. VERIFICAR INTEGRIDAD ENTRE PEDIDOS Y CLIENTES */

SELECT
    p.ID_pedido,
    p.ID_cliente
FROM pedido p
LEFT JOIN cliente c
    ON p.ID_cliente = c.ID_cliente
WHERE c.ID_cliente IS NULL;

/* 6. VERIFICAR CANTIDAD DE REGISTROS EN STAGING */

USE staging_jardineria;

SELECT 'stg_oficina' AS tabla, COUNT(*) AS total_registros FROM stg_oficina
UNION ALL
SELECT 'stg_empleado', COUNT(*) FROM stg_empleado
UNION ALL
SELECT 'stg_categoria_producto', COUNT(*) FROM stg_categoria_producto
UNION ALL
SELECT 'stg_cliente', COUNT(*) FROM stg_cliente
UNION ALL
SELECT 'stg_pedido', COUNT(*) FROM stg_pedido
UNION ALL
SELECT 'stg_producto', COUNT(*) FROM stg_producto
UNION ALL
SELECT 'stg_detalle_pedido', COUNT(*) FROM stg_detalle_pedido
UNION ALL
SELECT 'stg_pago', COUNT(*) FROM stg_pago;


/* 7. VERIFICAR CANTIDAD DE REGISTROS EN DATA MART */

USE Jardineria_DM;

SELECT 'DIM_CLIENTE' AS tabla, COUNT(*) AS total_registros FROM DIM_CLIENTE
UNION ALL
SELECT 'DIM_FECHA', COUNT(*) FROM DIM_FECHA
UNION ALL
SELECT 'DIM_PEDIDO', COUNT(*) FROM DIM_PEDIDO
UNION ALL
SELECT 'DIM_PRODUCTO', COUNT(*) FROM DIM_PRODUCTO
UNION ALL
SELECT 'DIM_VENDEDOR', COUNT(*) FROM DIM_VENDEDOR
UNION ALL
SELECT 'FACT_VENTAS', COUNT(*) FROM FACT_VENTAS;


/* 8. VERIFICAR VALORES NO VÁLIDOS EN LA TABLA DE HECHOS */

SELECT *
FROM FACT_VENTAS
WHERE cantidad <= 0
   OR precio_unitario <= 0
   OR importe_venta < 0;

PRINT 'FIN DE PRUEBAS DE CALIDAD DE DATOS';
