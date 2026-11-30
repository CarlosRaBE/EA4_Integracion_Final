
USE staging_jardineria;
GO

-- 1. TABLA STG_CATEGORIA_PRODUCTO
IF OBJECT_ID('dbo.stg_categoria_producto', 'U') IS NULL
CREATE TABLE dbo.stg_categoria_producto (
    Id_Categoria INT NOT NULL,
    Desc_Categoria VARCHAR(50) NOT NULL,
    descripcion_texto TEXT NULL,
    descripcion_html TEXT NULL,
    imagen VARCHAR(256) NULL,
    fecha_carga DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- 2. TABLA STG_CLIENTE
IF OBJECT_ID('dbo.stg_cliente', 'U') IS NULL
CREATE TABLE dbo.stg_cliente (
    ID_cliente INT NOT NULL,
    nombre_cliente VARCHAR(50) NOT NULL,
    nombre_contacto VARCHAR(30) NULL,
    apellido_contacto VARCHAR(30) NULL,
    telefono VARCHAR(15) NOT NULL,
    fax VARCHAR(15) NOT NULL,
    linea_direccion1 VARCHAR(50) NOT NULL,
    linea_direccion2 VARCHAR(50) NULL,
    ciudad VARCHAR(50) NOT NULL,
    region VARCHAR(50) NULL,
    pais VARCHAR(50) NULL,
    codigo_postal VARCHAR(10) NULL,
    ID_empleado_rep_ventas INT NULL,
    limite_credito NUMERIC(15,2) NULL,
    fecha_carga DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- 3. TABLA STG_DETALLE_PEDIDO
IF OBJECT_ID('dbo.stg_detalle_pedido', 'U') IS NULL
CREATE TABLE dbo.stg_detalle_pedido (
    ID_pedido INT NOT NULL,
    ID_producto VARCHAR(15) NOT NULL,
    cantidad INT NOT NULL,
    precio_unidad NUMERIC(15,2) NOT NULL,
    numero_linea SMALLINT NOT NULL,
    ID_detalle_pedido INT NULL,
    fecha_carga DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- 4. TABLA STG_EMPLEADO
IF OBJECT_ID('dbo.stg_empleado', 'U') IS NULL
CREATE TABLE dbo.stg_empleado (
    ID_empleado INT NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50) NULL,
    extension VARCHAR(10) NOT NULL,
    email VARCHAR(100) NOT NULL,
    ID_oficina INT NOT NULL,
    ID_jefe INT NULL,
    puesto VARCHAR(50) NULL,
    fecha_carga DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- 5. TABLA STG_OFICINA
IF OBJECT_ID('dbo.stg_oficina', 'U') IS NULL
CREATE TABLE dbo.stg_oficina (
    ID_oficina INT NOT NULL,
    Descripcion VARCHAR(10) NOT NULL,
    ciudad VARCHAR(30) NOT NULL,
    pais VARCHAR(50) NOT NULL,
    region VARCHAR(50) NULL,
    codigo_postal VARCHAR(10) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    linea_direccion1 VARCHAR(50) NOT NULL,
    linea_direccion2 VARCHAR(50) NULL,
    fecha_carga DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- 6. TABLA STG_PAGO
IF OBJECT_ID('dbo.stg_pago', 'U') IS NULL
CREATE TABLE dbo.stg_pago (
    ID_cliente INT NOT NULL,
    forma_pago VARCHAR(40) NOT NULL,
    id_transaccion VARCHAR(50) NOT NULL,
    fecha_pago DATE NOT NULL,
    total NUMERIC(15,2) NOT NULL,
    ID_pago INT NULL,
    fecha_carga DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- 7. TABLA STG_PEDIDO
IF OBJECT_ID('dbo.stg_pedido', 'U') IS NULL
CREATE TABLE dbo.stg_pedido (
    ID_pedido INT NOT NULL,
    fecha_pedido DATE NOT NULL,
    fecha_esperada DATE NOT NULL,
    fecha_entrega DATE NULL,
    estado VARCHAR(15) NOT NULL,
    comentarios TEXT NULL,
    ID_cliente INT NOT NULL,
    fecha_carga DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- 8. TABLA STG_PRODUCTO
IF OBJECT_ID('dbo.stg_producto', 'U') IS NULL
CREATE TABLE dbo.stg_producto (
    ID_producto VARCHAR(15) NOT NULL,
    nombre VARCHAR(70) NOT NULL,
    Categoria INT NOT NULL,
    dimensiones VARCHAR(25) NULL,
    proveedor VARCHAR(50) NULL,
    descripcion TEXT NULL,
    cantidad_en_stock SMALLINT NOT NULL,
    precio_venta NUMERIC(15,2) NOT NULL,
    precio_proveedor NUMERIC(15,2) NULL,
    CodigoProducto VARCHAR(15) NULL,
    fecha_carga DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO
