/*
EA2 - Base de Datos II
Creación de una base de datos de Staging para Jardinería
Motor: Microsoft SQL Server (SQL Server Express)

IMPORTANTE:
- Este archivo documenta el procedimiento realizado.
- La base de datos de origen es jardineria.
- La base de datos de destino es staging_jardineria.
- Ejecutar en orden y una sola vez sobre una base de Staging vacía.
- No elimina ni modifica la base de datos de origen.
*/

------------------------------------------------------------
-- 1. CREACIÓN DE LA BASE DE DATOS STAGING
------------------------------------------------------------
USE master;
GO

IF DB_ID(N'staging_jardineria') IS NULL
BEGIN
    CREATE DATABASE staging_jardineria;
END;
GO

------------------------------------------------------------
-- 2. CREACIÓN DE LAS NUEVE TABLAS VACÍAS DE STAGING
-- SELECT TOP (0) copia la estructura de columnas, pero no
-- copia índices, restricciones, valores predeterminados ni
-- desencadenadores de las tablas de origen.
------------------------------------------------------------
USE staging_jardineria;
GO

IF OBJECT_ID(N'dbo.stg_oficina', N'U') IS NULL
    SELECT TOP (0) * INTO dbo.stg_oficina
    FROM jardineria.dbo.oficina;

IF OBJECT_ID(N'dbo.stg_empleado', N'U') IS NULL
    SELECT TOP (0) * INTO dbo.stg_empleado
    FROM jardineria.dbo.empleado;

IF OBJECT_ID(N'dbo.stg_categoria_producto', N'U') IS NULL
    SELECT TOP (0) * INTO dbo.stg_categoria_producto
    FROM jardineria.dbo.Categoria_producto;

IF OBJECT_ID(N'dbo.stg_cliente', N'U') IS NULL
    SELECT TOP (0) * INTO dbo.stg_cliente
    FROM jardineria.dbo.cliente;

IF OBJECT_ID(N'dbo.stg_pedido', N'U') IS NULL
    SELECT TOP (0) * INTO dbo.stg_pedido
    FROM jardineria.dbo.pedido;

IF OBJECT_ID(N'dbo.stg_producto', N'U') IS NULL
    SELECT TOP (0) * INTO dbo.stg_producto
    FROM jardineria.dbo.producto;

IF OBJECT_ID(N'dbo.stg_detalle_pedido', N'U') IS NULL
    SELECT TOP (0) * INTO dbo.stg_detalle_pedido
    FROM jardineria.dbo.detalle_pedido;

IF OBJECT_ID(N'dbo.stg_detalle_pedido_sin_pedido', N'U') IS NULL
    SELECT TOP (0) * INTO dbo.stg_detalle_pedido_sin_pedido
    FROM jardineria.dbo.detalle_pedido_sin_pedido;

IF OBJECT_ID(N'dbo.stg_pago', N'U') IS NULL
    SELECT TOP (0) * INTO dbo.stg_pago
    FROM jardineria.dbo.pago;
GO

------------------------------------------------------------
-- 3. TRANSFERENCIA DE LAS CINCO TABLAS CON IDENTITY
-- Se generan las listas de columnas para conservar los IDs.
-- Este bloque supone que las tablas destino están vacías.
------------------------------------------------------------
USE staging_jardineria;
GO

DECLARE @Tabla SYSNAME;
DECLARE @Columnas NVARCHAR(MAX);
DECLARE @SQL NVARCHAR(MAX);
DECLARE @Origen SYSNAME;

DECLARE tablas_cursor CURSOR LOCAL FAST_FORWARD FOR
SELECT nombre
FROM (VALUES
    (N'stg_oficina'),
    (N'stg_empleado'),
    (N'stg_categoria_producto'),
    (N'stg_cliente'),
    (N'stg_pedido')
) AS T(nombre);

OPEN tablas_cursor;
FETCH NEXT FROM tablas_cursor INTO @Tabla;

WHILE @@FETCH_STATUS = 0
BEGIN
    SET @Origen = CASE @Tabla
        WHEN N'stg_categoria_producto' THEN N'Categoria_producto'
        ELSE REPLACE(@Tabla, N'stg_', N'')
    END;

    SELECT @Columnas = STUFF((
        SELECT N', ' + QUOTENAME(c.name)
        FROM staging_jardineria.sys.columns AS c
        INNER JOIN jardineria.sys.columns AS o
            ON o.name = c.name
        WHERE c.object_id = OBJECT_ID(N'dbo.' + @Tabla)
          AND o.object_id = OBJECT_ID(N'jardineria.dbo.' + @Origen)
        ORDER BY c.column_id
        FOR XML PATH(''), TYPE
    ).value('.', 'NVARCHAR(MAX)'), 1, 2, N'');

    SET @SQL = N'
        SET IDENTITY_INSERT dbo.' + QUOTENAME(@Tabla) + N' ON;

        INSERT INTO dbo.' + QUOTENAME(@Tabla) + N' (' + @Columnas + N')
        SELECT ' + @Columnas + N'
        FROM jardineria.dbo.' + QUOTENAME(@Origen) + N';

        SET IDENTITY_INSERT dbo.' + QUOTENAME(@Tabla) + N' OFF;
    ';

    EXEC sys.sp_executesql @SQL;

    FETCH NEXT FROM tablas_cursor INTO @Tabla;
END;

CLOSE tablas_cursor;
DEALLOCATE tablas_cursor;
GO

------------------------------------------------------------
-- 4. TRANSFERENCIA DE LAS CUATRO TABLAS SIN IDENTITY
------------------------------------------------------------
INSERT INTO dbo.stg_producto
SELECT * FROM jardineria.dbo.producto;
GO

INSERT INTO dbo.stg_detalle_pedido
SELECT * FROM jardineria.dbo.detalle_pedido;
GO

INSERT INTO dbo.stg_detalle_pedido_sin_pedido
SELECT * FROM jardineria.dbo.detalle_pedido_sin_pedido;
GO

INSERT INTO dbo.stg_pago
SELECT * FROM jardineria.dbo.pago;
GO

------------------------------------------------------------
-- 5. VALIDACIÓN DE CANTIDADES ENTRE ORIGEN Y STAGING
------------------------------------------------------------
SELECT N'oficina' AS Tabla,
       (SELECT COUNT(*) FROM jardineria.dbo.oficina) AS Origen,
       (SELECT COUNT(*) FROM staging_jardineria.dbo.stg_oficina) AS Staging
UNION ALL
SELECT N'empleado',
       (SELECT COUNT(*) FROM jardineria.dbo.empleado),
       (SELECT COUNT(*) FROM staging_jardineria.dbo.stg_empleado)
UNION ALL
SELECT N'categoria_producto',
       (SELECT COUNT(*) FROM jardineria.dbo.Categoria_producto),
       (SELECT COUNT(*) FROM staging_jardineria.dbo.stg_categoria_producto)
UNION ALL
SELECT N'cliente',
       (SELECT COUNT(*) FROM jardineria.dbo.cliente),
       (SELECT COUNT(*) FROM staging_jardineria.dbo.stg_cliente)
UNION ALL
SELECT N'pedido',
       (SELECT COUNT(*) FROM jardineria.dbo.pedido),
       (SELECT COUNT(*) FROM staging_jardineria.dbo.stg_pedido)
UNION ALL
SELECT N'producto',
       (SELECT COUNT(*) FROM jardineria.dbo.producto),
       (SELECT COUNT(*) FROM staging_jardineria.dbo.stg_producto)
UNION ALL
SELECT N'detalle_pedido',
       (SELECT COUNT(*) FROM jardineria.dbo.detalle_pedido),
       (SELECT COUNT(*) FROM staging_jardineria.dbo.stg_detalle_pedido)
UNION ALL
SELECT N'detalle_pedido_sin_pedido',
       (SELECT COUNT(*) FROM jardineria.dbo.detalle_pedido_sin_pedido),
       (SELECT COUNT(*) FROM staging_jardineria.dbo.stg_detalle_pedido_sin_pedido)
UNION ALL
SELECT N'pago',
       (SELECT COUNT(*) FROM jardineria.dbo.pago),
       (SELECT COUNT(*) FROM staging_jardineria.dbo.stg_pago);
GO

------------------------------------------------------------
-- 6. RESPALDOS
-- Los respaldos se realizaron desde SSMS:
-- Tareas > Copia de seguridad > Completa.
-- Archivos generados:
-- jardineria.bak
-- staging_jardineria.bak
------------------------------------------------------------
