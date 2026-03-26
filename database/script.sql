CREATE DATABASE paquexpress;
USE paquexpress;

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    correo VARCHAR(100),
    password VARCHAR(255)
);

CREATE TABLE paquetes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    direccion TEXT,
    estado VARCHAR(50)
);

CREATE TABLE entregas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    paquete_id INT,
    usuario_id INT,
    foto TEXT,
    latitud DOUBLE,
    longitud DOUBLE,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO paquetes (direccion, estado) VALUES
('Av. Siempre Viva 742', 'pendiente'),
('Calle Reforma 123', 'pendiente');
