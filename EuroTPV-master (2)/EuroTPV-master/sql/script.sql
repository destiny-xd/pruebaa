-- Creación de la base de datos (opcional)
CREATE DATABASE IF NOT EXISTS eurotpv
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE eurotpv;

-- 1. Tabla EMPLEADO
CREATE TABLE empleado (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    usuario VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol VARCHAR(50) NOT NULL,

    -- Campos de auditoría
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    usuario_creacion VARCHAR(50) NOT NULL,
    fecha_modificacion DATETIME NULL ON UPDATE CURRENT_TIMESTAMP,
    usuario_modificacion VARCHAR(50) NULL,
    fecha_baja DATETIME NULL,
    usuario_baja VARCHAR(50) NULL
) ENGINE=InnoDB;

-- 2. Tabla MESA
CREATE TABLE mesa (
    numero INT PRIMARY KEY,
    estado VARCHAR(30) NOT NULL DEFAULT 'LIBRE'
) ENGINE=InnoDB;

-- 3. Tabla PRODUCTO
CREATE TABLE producto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    iva_porcentaje INT NOT NULL DEFAULT 10,
    activo BOOLEAN NOT NULL DEFAULT TRUE,

    -- Campos de auditoría
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    usuario_creacion VARCHAR(50) NOT NULL,
    fecha_modificacion DATETIME NULL ON UPDATE CURRENT_TIMESTAMP,
    usuario_modificacion VARCHAR(50) NULL,
    fecha_baja DATETIME NULL,
    usuario_baja VARCHAR(50) NULL
) ENGINE=InnoDB;

-- 4. Tabla VENTA
CREATE TABLE venta (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_empleado INT NOT NULL,
    id_mesa INT NULL, -- NULL permitido por cardinalidad opcional (0..1)
    subtotal DECIMAL(10, 2) NOT NULL,
    iva_porcentaje INT NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    metodo_pago VARCHAR(30) NOT NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'ABIERTA',

    -- Campos de auditoría
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    usuario_creacion VARCHAR(50) NOT NULL,
    fecha_modificacion DATETIME NULL ON UPDATE CURRENT_TIMESTAMP,
    usuario_modificacion VARCHAR(50) NULL,
    fecha_baja DATETIME NULL,
    usuario_baja VARCHAR(50) NULL,

    -- Claves foráneas
    CONSTRAINT fk_venta_empleado
        FOREIGN KEY (id_empleado) REFERENCES empleado(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_venta_mesa
        FOREIGN KEY (id_mesa) REFERENCES mesa(numero)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- 5. Tabla LINEA_TICKET
CREATE TABLE linea_ticket (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_ticket INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    precio_ud DECIMAL(10, 2) NOT NULL,
    iva_porcentaje INT NOT NULL,

    -- Claves foráneas
    CONSTRAINT fk_linea_venta
        FOREIGN KEY (id_ticket) REFERENCES venta(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_linea_producto
        FOREIGN KEY (id_producto) REFERENCES producto(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Índices recomendados para consultas frecuentes
CREATE INDEX idx_venta_fecha ON venta(fecha_hora);
CREATE INDEX idx_venta_estado ON venta(estado);
CREATE INDEX idx_producto_categoria ON producto(categoria);


