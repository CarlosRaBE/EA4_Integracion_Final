/* =====================================================
   EA3 - PROCESO ETL JARDINERIA
   Data Mart: Jardineria_DM
   Base de origen: jardineria
   Base intermedia: staging_jardineria

   Contenido:
   1. Creacion de dimensiones
   2. Carga de dimensiones
   3. Creacion y carga de FACT_VENTAS
   4. Validaciones y resultados
   ===================================================== */
/* =====================================================
USE [Jardineria_DM]
GO
/****** Objeto: Table [dbo].[DIM_CLIENTE] Fecha de script: 24/11/2026 4:09:21 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DIM_CLIENTE](
	[cliente_key] [int] IDENTITY(1,1) NOT NULL,
	[id_cliente_origen] [int] NOT NULL,
	[nombre_cliente] [varchar](50) NOT NULL,
	[nombre_contacto] [varchar](30) NULL,
	[apellido_contacto] [varchar](30) NULL,
	[telefono] [varchar](15) NULL,
	[ciudad] [varchar](50) NULL,
	[region] [varchar](50) NULL,
	[pais] [varchar](50) NULL,
	[codigo_postal] [varchar](10) NULL,
	[limite_credito] [decimal](15, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[cliente_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_DIM_CLIENTE_ORIGEN] UNIQUE NONCLUSTERED 
(
	[id_cliente_origen] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[DIM_FECHA] Fecha de script: 24/11/2026 4:09:21 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DIM_FECHA](
	[fecha_key] [int] NOT NULL,
	[fecha] [date] NOT NULL,
	[dia] [tinyint] NOT NULL,
	[mes] [tinyint] NOT NULL,
	[nombre_mes] [varchar](15) NOT NULL,
	[trimestre] [tinyint] NOT NULL,
	[anio] [smallint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[fecha_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[DIM_PEDIDO] Fecha de script: 24/11/2026 4:09:21 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DIM_PEDIDO](
	[pedido_key] [int] IDENTITY(1,1) NOT NULL,
	[id_pedido_origen] [int] NOT NULL,
	[estado] [varchar](15) NOT NULL,
	[fecha_esperada] [date] NULL,
	[fecha_entrega] [date] NULL,
PRIMARY KEY CLUSTERED 
(
	[pedido_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_DIM_PEDIDO_ORIGEN] UNIQUE NONCLUSTERED 
(
	[id_pedido_origen] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[DIM_PRODUCTO] Fecha de script: 24/11/2026 4:09:21 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DIM_PRODUCTO](
	[producto_key] [int] IDENTITY(1,1) NOT NULL,
	[id_producto_origen] [varchar](15) NOT NULL,
	[nombre] [varchar](70) NOT NULL,
	[proveedor] [varchar](50) NULL,
	[dimensiones] [varchar](25) NULL,
	[categoria] [varchar](50) NULL,
	[precio_venta] [decimal](15, 2) NULL,
	[precio_proveedor] [decimal](15, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[producto_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_DIM_PRODUCTO_ORIGEN] UNIQUE NONCLUSTERED 
(
	[id_producto_origen] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[DIM_VENDEDOR] Fecha de script: 24/11/2026 4:09:21 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DIM_VENDEDOR](
	[vendedor_key] [int] IDENTITY(1,1) NOT NULL,
	[id_empleado_origen] [int] NULL,
	[nombre_completo] [varchar](150) NOT NULL,
	[puesto] [varchar](50) NULL,
	[oficina_ciudad] [varchar](30) NULL,
	[oficina_pais] [varchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[vendedor_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[FACT_VENTAS] Fecha de script: 24/11/2026 4:09:21 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FACT_VENTAS](
	[fact_venta_key] [bigint] IDENTITY(1,1) NOT NULL,
	[fecha_key] [int] NOT NULL,
	[producto_key] [int] NOT NULL,
	[cliente_key] [int] NOT NULL,
	[vendedor_key] [int] NOT NULL,
	[pedido_key] [int] NOT NULL,
	[id_pedido_origen] [int] NOT NULL,
	[id_producto_origen] [varchar](15) NOT NULL,
	[numero_linea] [smallint] NOT NULL,
	[cantidad] [int] NOT NULL,
	[precio_unitario] [decimal](15, 2) NOT NULL,
	[importe_venta] [decimal](17, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[fact_venta_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[FACT_VENTAS]  WITH CHECK ADD  CONSTRAINT [FK_FACT_CLIENTE] FOREIGN KEY([cliente_key])
REFERENCES [dbo].[DIM_CLIENTE] ([cliente_key])
GO
ALTER TABLE [dbo].[FACT_VENTAS] CHECK CONSTRAINT [FK_FACT_CLIENTE]
GO
ALTER TABLE [dbo].[FACT_VENTAS]  WITH CHECK ADD  CONSTRAINT [FK_FACT_FECHA] FOREIGN KEY([fecha_key])
REFERENCES [dbo].[DIM_FECHA] ([fecha_key])
GO
ALTER TABLE [dbo].[FACT_VENTAS] CHECK CONSTRAINT [FK_FACT_FECHA]
GO
ALTER TABLE [dbo].[FACT_VENTAS]  WITH CHECK ADD  CONSTRAINT [FK_FACT_PEDIDO] FOREIGN KEY([pedido_key])
REFERENCES [dbo].[DIM_PEDIDO] ([pedido_key])
GO
ALTER TABLE [dbo].[FACT_VENTAS] CHECK CONSTRAINT [FK_FACT_PEDIDO]
GO
ALTER TABLE [dbo].[FACT_VENTAS]  WITH CHECK ADD  CONSTRAINT [FK_FACT_PRODUCTO] FOREIGN KEY([producto_key])
REFERENCES [dbo].[DIM_PRODUCTO] ([producto_key])
GO
ALTER TABLE [dbo].[FACT_VENTAS] CHECK CONSTRAINT [FK_FACT_PRODUCTO]
GO
ALTER TABLE [dbo].[FACT_VENTAS]  WITH CHECK ADD  CONSTRAINT [FK_FACT_VENDEDOR] FOREIGN KEY([vendedor_key])
REFERENCES [dbo].[DIM_VENDEDOR] ([vendedor_key])
GO
ALTER TABLE [dbo].[FACT_VENTAS] CHECK CONSTRAINT [FK_FACT_VENDEDOR]
GO
USE Jardineria_DM;
GO
SELECT 'DIM_FECHA' AS Tabla, COUNT(*) AS Registros FROM DIM_FECHA
UNION ALL
SELECT 'DIM_PRODUCTO', COUNT(*) FROM DIM_PRODUCTO
UNION ALL
SELECT 'DIM_CLIENTE', COUNT(*) FROM DIM_CLIENTE
UNION ALL
SELECT 'DIM_VENDEDOR', COUNT(*) FROM DIM_VENDEDOR
UNION ALL
SELECT 'DIM_PEDIDO', COUNT(*) FROM DIM_PEDIDO
UNION ALL
SELECT 'FACT_VENTAS', COUNT(*) FROM FACT_VENTAS;
USE Jardineria_DM;
GO

SELECT
    COUNT(*) AS Total_ventas,
    SUM(CASE WHEN df.fecha_key IS NULL THEN 1 ELSE 0 END) AS Sin_fecha,
    SUM(CASE WHEN dp.producto_key IS NULL THEN 1 ELSE 0 END) AS Sin_producto,
    SUM(CASE WHEN dc.cliente_key IS NULL THEN 1 ELSE 0 END) AS Sin_cliente,
    SUM(CASE WHEN dv.vendedor_key IS NULL THEN 1 ELSE 0 END) AS Sin_vendedor,
    SUM(CASE WHEN dpe.pedido_key IS NULL THEN 1 ELSE 0 END) AS Sin_pedido
FROM FACT_VENTAS fv
LEFT JOIN DIM_FECHA df ON fv.fecha_key = df.fecha_key
LEFT JOIN DIM_PRODUCTO dp ON fv.producto_key = dp.producto_key
LEFT JOIN DIM_CLIENTE dc ON fv.cliente_key = dc.cliente_key
LEFT JOIN DIM_VENDEDOR dv ON fv.vendedor_key = dv.vendedor_key
LEFT JOIN DIM_PEDIDO dpe ON fv.pedido_key = dpe.pedido_key;
GO
USE Jardineria_DM;
GO

SELECT TOP 10
    dp.id_producto_origen,
    dp.nombre,
    dp.categoria,
    SUM(fv.cantidad) AS unidades_vendidas,
    SUM(fv.importe_venta) AS importe_total
FROM FACT_VENTAS fv
INNER JOIN DIM_PRODUCTO dp
    ON fv.producto_key = dp.producto_key
INNER JOIN DIM_PEDIDO dpe
    ON fv.pedido_key = dpe.pedido_key
WHERE dpe.estado = 'Entregado'
GROUP BY
    dp.id_producto_origen,
    dp.nombre,
    dp.categoria
ORDER BY SUM(fv.cantidad) DESC;
GO
USE Jardineria_DM;
GO

SELECT
    categoria,
    COUNT(*) AS cantidad_productos
FROM DIM_PRODUCTO
GROUP BY categoria
ORDER BY COUNT(*) DESC;
GO
USE Jardineria_DM;
GO
SELECT
    df.anio,
    COUNT(*) AS lineas_venta,
    SUM(fv.cantidad) AS unidades_vendidas,
    SUM(fv.importe_venta) AS total_ventas
FROM FACT_VENTAS fv
INNER JOIN DIM_FECHA df
    ON fv.fecha_key = df.fecha_key
INNER JOIN DIM_PEDIDO dpe
    ON fv.pedido_key = dpe.pedido_key
WHERE dpe.estado = 'Entregado'
GROUP BY df.anio
ORDER BY SUM(fv.importe_venta) DESC;
GO
   1. CARGA DE DIM_FECHA
   Se generan las fechas entre la primera y la
   ultima fecha de pedido registrada en Staging.
   ===================================================== */

USE Jardineria_DM;
GO

DECLARE @FechaInicio DATE;
DECLARE @FechaFin DATE;

SELECT
    @FechaInicio = MIN(fecha_pedido),
    @FechaFin = MAX(fecha_pedido)
FROM staging_jardineria.dbo.stg_pedido;

SET LANGUAGE Spanish;

;WITH Calendario AS
(
    SELECT @FechaInicio AS fecha

    UNION ALL

    SELECT DATEADD(DAY, 1, fecha)
    FROM Calendario
    WHERE fecha < @FechaFin
)
INSERT INTO DIM_FECHA
(
    fecha_key,
    fecha,
    dia,
    mes,
    nombre_mes,
    trimestre,
    anio
)
SELECT
    CONVERT(INT, CONVERT(CHAR(8), fecha, 112)),
    fecha,
    DAY(fecha),
    MONTH(fecha),
    DATENAME(MONTH, fecha),
    DATEPART(QUARTER, fecha),
    YEAR(fecha)
FROM Calendario
OPTION (MAXRECURSION 0);
GO
/* =====================================================
   2. CARGA DE DIM_PRODUCTO
   La categoria se incorpora como atributo del producto.
   ===================================================== */

INSERT INTO DIM_PRODUCTO
(
    id_producto_origen,
    nombre,
    proveedor,
    dimensiones,
    categoria,
    precio_venta,
    precio_proveedor
)
SELECT
    p.ID_producto,
    p.nombre,
    p.proveedor,
    p.dimensiones,
    c.Desc_Categoria,
    p.precio_venta,
    p.precio_proveedor
FROM staging_jardineria.dbo.stg_producto p
LEFT JOIN staging_jardineria.dbo.stg_categoria_producto c
    ON p.Categoria = c.Id_Categoria;
GO
/* =====================================================
   3. CARGA DE DIM_CLIENTE
   ===================================================== */

INSERT INTO DIM_CLIENTE
(
    id_cliente_origen,
    nombre_cliente,
    nombre_contacto,
    apellido_contacto,
    telefono,
    ciudad,
    region,
    pais,
    codigo_postal,
    limite_credito
)
SELECT
    ID_cliente,
    nombre_cliente,
    nombre_contacto,
    apellido_contacto,
    telefono,
    ciudad,
    region,
    pais,
    codigo_postal,
    limite_credito
FROM staging_jardineria.dbo.stg_cliente;
GO
/* =====================================================
   4. CARGA DE DIM_VENDEDOR
   Se relacionan empleados y oficinas.
   ===================================================== */

INSERT INTO DIM_VENDEDOR
(
    id_empleado_origen,
    nombre_completo,
    puesto,
    oficina_ciudad,
    oficina_pais
)
SELECT
    e.ID_empleado,
    LTRIM(RTRIM(CONCAT(
        e.nombre, ' ',
        e.apellido1, ' ',
        e.apellido2
    ))),
    e.puesto,
    o.ciudad,
    o.pais
FROM staging_jardineria.dbo.stg_empleado e
LEFT JOIN staging_jardineria.dbo.stg_oficina o
    ON e.ID_oficina = o.ID_oficina;
GO

/* Registro tecnico para clientes sin representante asignado */

INSERT INTO DIM_VENDEDOR
(
    id_empleado_origen,
    nombre_completo,
    puesto,
    oficina_ciudad,
    oficina_pais
)
VALUES
(
    NULL,
    'No asignado',
    'Sin representante registrado',
    NULL,
    NULL
);
GO
/* =====================================================
   5. CARGA DE DIM_PEDIDO
   ===================================================== */

INSERT INTO DIM_PEDIDO
(
    id_pedido_origen,
    estado,
    fecha_esperada,
    fecha_entrega
)
SELECT
    ID_pedido,
    estado,
    fecha_esperada,
    fecha_entrega
FROM staging_jardineria.dbo.stg_pedido;
GO
/* =====================================================
   6. CARGA DE FACT_VENTAS
   Cada registro representa una linea de detalle.
   Se utiliza la tabla stg_detalle_pedido.
   Los detalles sin pedido asociado se conservan
   en Staging y no se incluyen en la tabla de hechos.
   ===================================================== */

INSERT INTO FACT_VENTAS
(
    fecha_key,
    producto_key,
    cliente_key,
    vendedor_key,
    pedido_key,
    id_pedido_origen,
    id_producto_origen,
    numero_linea,
    cantidad,
    precio_unitario,
    importe_venta
)
SELECT
    df.fecha_key,
    dp.producto_key,
    dc.cliente_key,
    COALESCE(dv.vendedor_key, 32),
    dpe.pedido_key,
    p.ID_pedido,
    det.ID_producto,
    det.numero_linea,
    det.cantidad,
    det.precio_unidad,
    det.cantidad * det.precio_unidad
FROM staging_jardineria.dbo.stg_detalle_pedido det
INNER JOIN staging_jardineria.dbo.stg_pedido p
    ON det.ID_pedido = p.ID_pedido
INNER JOIN staging_jardineria.dbo.stg_cliente c
    ON p.ID_cliente = c.ID_cliente
INNER JOIN DIM_FECHA df
    ON p.fecha_pedido = df.fecha
INNER JOIN DIM_PRODUCTO dp
    ON det.ID_producto = dp.id_producto_origen
INNER JOIN DIM_CLIENTE dc
    ON c.ID_cliente = dc.id_cliente_origen
LEFT JOIN DIM_VENDEDOR dv
    ON c.ID_empleado_rep_ventas = dv.id_empleado_origen
INNER JOIN DIM_PEDIDO dpe
    ON p.ID_pedido = dpe.id_pedido_origen;
GO
/* =====================================================
   7. VALIDACION DE REGISTROS CARGADOS
   ===================================================== */

USE Jardineria_DM;
GO

SELECT 'DIM_FECHA' AS Tabla, COUNT(*) AS Registros FROM DIM_FECHA
UNION ALL
SELECT 'DIM_PRODUCTO', COUNT(*) FROM DIM_PRODUCTO
UNION ALL
SELECT 'DIM_CLIENTE', COUNT(*) FROM DIM_CLIENTE
UNION ALL
SELECT 'DIM_VENDEDOR', COUNT(*) FROM DIM_VENDEDOR
UNION ALL
SELECT 'DIM_PEDIDO', COUNT(*) FROM DIM_PEDIDO
UNION ALL
SELECT 'FACT_VENTAS', COUNT(*) FROM FACT_VENTAS;
GO

/* =====================================================
   8. VALIDACION DE INTEGRIDAD REFERENCIAL
   ===================================================== */

SELECT
    COUNT(*) AS Total_ventas,
    SUM(CASE WHEN df.fecha_key IS NULL THEN 1 ELSE 0 END) AS Sin_fecha,
    SUM(CASE WHEN dp.producto_key IS NULL THEN 1 ELSE 0 END) AS Sin_producto,
    SUM(CASE WHEN dc.cliente_key IS NULL THEN 1 ELSE 0 END) AS Sin_cliente,
    SUM(CASE WHEN dv.vendedor_key IS NULL THEN 1 ELSE 0 END) AS Sin_vendedor,
    SUM(CASE WHEN dpe.pedido_key IS NULL THEN 1 ELSE 0 END) AS Sin_pedido
FROM FACT_VENTAS fv
LEFT JOIN DIM_FECHA df ON fv.fecha_key = df.fecha_key
LEFT JOIN DIM_PRODUCTO dp ON fv.producto_key = dp.producto_key
LEFT JOIN DIM_CLIENTE dc ON fv.cliente_key = dc.cliente_key
LEFT JOIN DIM_VENDEDOR dv ON fv.vendedor_key = dv.vendedor_key
LEFT JOIN DIM_PEDIDO dpe ON fv.pedido_key = dpe.pedido_key;
GO
/* =====================================================
   9. ANALISIS DE LOS 10 PRODUCTOS MAS VENDIDOS
   Solo se consideran pedidos entregados.
   ===================================================== */

SELECT TOP 10
    dp.id_producto_origen,
    dp.nombre,
    dp.categoria,
    SUM(fv.cantidad) AS unidades_vendidas,
    SUM(fv.importe_venta) AS importe_total
FROM FACT_VENTAS fv
INNER JOIN DIM_PRODUCTO dp
    ON fv.producto_key = dp.producto_key
INNER JOIN DIM_PEDIDO dpe
    ON fv.pedido_key = dpe.pedido_key
WHERE dpe.estado = 'Entregado'
GROUP BY
    dp.id_producto_origen,
    dp.nombre,
    dp.categoria
ORDER BY SUM(fv.cantidad) DESC;
GO
/* =====================================================
   10. CANTIDAD DE PRODUCTOS POR CATEGORIA
   ===================================================== */

SELECT
    categoria,
    COUNT(*) AS cantidad_productos
FROM DIM_PRODUCTO
GROUP BY categoria
ORDER BY COUNT(*) DESC;
GO
/* =====================================================
   11. ANALISIS DE VENTAS POR AÑO
   Solo se consideran pedidos entregados.
   ===================================================== */

SELECT
    df.anio,
    COUNT(*) AS lineas_venta,
    SUM(fv.cantidad) AS unidades_vendidas,
    SUM(fv.importe_venta) AS total_ventas
FROM FACT_VENTAS fv
INNER JOIN DIM_FECHA df
    ON fv.fecha_key = df.fecha_key
INNER JOIN DIM_PEDIDO dpe
    ON fv.pedido_key = dpe.pedido_key
WHERE dpe.estado = 'Entregado'
GROUP BY df.anio
ORDER BY SUM(fv.importe_venta) DESC;
GO