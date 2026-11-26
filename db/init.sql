-- ============================================================
--  Script de inicialización de la base de datos "inventario"
--  Café Pitahaya (organización ficticia, Hermosillo, Sonora)
--  MySQL lo ejecuta automáticamente SOLO la primera vez,
--  cuando el volumen inventario_datos_mysql está vacío.
-- ============================================================

SET NAMES utf8mb4;
USE inventario;

CREATE TABLE IF NOT EXISTS equipos (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    tipo            ENUM('Terminal punto de venta','Computadora','Impresora de tickets','Router','Tableta','Otro') NOT NULL,
    marca           VARCHAR(50)  NOT NULL,
    numero_serie    VARCHAR(50)  NOT NULL UNIQUE,
    ubicacion       VARCHAR(100) NOT NULL,
    estado          ENUM('Activo','En reparación','Baja') NOT NULL DEFAULT 'Activo',
    fecha_registro  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Registros de ejemplo (datos ficticios)
INSERT INTO equipos (nombre, tipo, marca, numero_serie, ubicacion, estado) VALUES
('Caja principal',       'Terminal punto de venta', 'HP',      'TPV-0001', 'Barra de cobro', 'Activo'),
('Router principal',     'Router',                  'TP-Link', 'RT-0001',  'Oficina',        'Activo'),
('Impresora de tickets', 'Impresora de tickets',    'Epson',   'IMP-0001', 'Barra de cobro', 'En reparación');
