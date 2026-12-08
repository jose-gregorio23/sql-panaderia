-- ============================================================
-- Base de datos: Panadería
-- Esquema para MySQL 8 / MariaDB 10.4+
-- ============================================================

CREATE DATABASE IF NOT EXISTS panaderia
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE panaderia;

DROP TABLE IF EXISTS detalle_ventas;
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS proveedores;

CREATE TABLE clientes (
    id        INT         NOT NULL PRIMARY KEY,
    nombre    VARCHAR(50) NOT NULL,
    apellido  VARCHAR(50) NOT NULL,
    telefono  VARCHAR(15) NOT NULL,
    distrito  VARCHAR(50) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE productos (
    id         INT           NOT NULL PRIMARY KEY,
    nombre     VARCHAR(60)   NOT NULL,
    categoria  VARCHAR(30)   NOT NULL,
    precio     DECIMAL(8,2)  NOT NULL,
    stock      INT           NOT NULL DEFAULT 0,
    CONSTRAINT chk_producto_precio CHECK (precio >= 0),
    CONSTRAINT chk_producto_stock  CHECK (stock >= 0)
) ENGINE = InnoDB;

CREATE TABLE proveedores (
    id        INT         NOT NULL PRIMARY KEY,
    nombre    VARCHAR(60) NOT NULL,
    telefono  VARCHAR(15) NOT NULL,
    producto  VARCHAR(50) NOT NULL,
    ciudad    VARCHAR(50) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE ventas (
    id           INT           NOT NULL PRIMARY KEY,
    id_cliente   INT           NOT NULL,
    fecha        DATE          NOT NULL,
    metodo_pago  VARCHAR(20)   NOT NULL,
    total        DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_venta_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_venta_total CHECK (total >= 0),
    INDEX idx_venta_fecha (fecha)
) ENGINE = InnoDB;

CREATE TABLE detalle_ventas (
    id               INT          NOT NULL PRIMARY KEY,
    id_venta         INT          NOT NULL,
    id_producto      INT          NOT NULL,
    cantidad         INT          NOT NULL,
    precio_unitario  DECIMAL(8,2) NOT NULL,
    CONSTRAINT fk_detalle_venta
        FOREIGN KEY (id_venta) REFERENCES ventas (id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (id_producto) REFERENCES productos (id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_detalle_cantidad CHECK (cantidad > 0),
    CONSTRAINT chk_detalle_precio   CHECK (precio_unitario >= 0)
) ENGINE = InnoDB;
