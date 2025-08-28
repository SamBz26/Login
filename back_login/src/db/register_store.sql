CREATE DATABASE register_store;
USE register_store;

CREATE TABLE personas(
    id_persona INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    tipo_identificacion VARCHAR(20) NOT NULL,
    nuip INT,
    email VARCHAR(100) NOT NULL,
    clave VARCHAR(100) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    fecha_registro DATE DEFAULT (CURRENT_DATE),
    imagen LONGBLOB 
);

SELECT * FROM personas;

CREATE TABLE usuarios(
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    clave VARCHAR(100) NOT NULL,
    rol ENUM('cliente', 'admin', 'super_usuario') DEFAULT 'cliente',
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
    );

SELECT * FROM usuarios;

CREATE TABLE productos(
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    categoria VARCHAR(50),
    entradas INT DEFAULT 0,
    salidas INT DEFAULT 0,
    stock INT AS (entradas - salidas) virtual,
    precio DECIMAL(10,2) NOT NULL,
    imagen LONGBLOB,
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM productos;