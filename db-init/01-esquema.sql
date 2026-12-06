CREATE TABLE roles (
    id_rol SERIAL PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL UNIQUE
);

INSERT INTO roles (id_rol, nombre) VALUES (1, 'administrador'), (2, 'cliente');
SELECT setval(pg_get_serial_sequence('roles', 'id_rol'), 2);

CREATE TABLE usuarios (
    id_usuario SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(150) NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    id_rol INT NOT NULL DEFAULT 2 REFERENCES roles(id_rol)
);

CREATE UNIQUE INDEX uq_usuarios_correo ON usuarios (LOWER(correo));

CREATE TABLE tipos_habitacion (
    id_tipo SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);

INSERT INTO tipos_habitacion (nombre) VALUES ('Sencilla'), ('Doble'), ('Premium');

CREATE TABLE habitaciones (
    numero INT PRIMARY KEY,
    id_tipo INT REFERENCES tipos_habitacion(id_tipo),
    precio NUMERIC(10,2),
    estado VARCHAR(20) DEFAULT 'disponible'
);

CREATE TABLE reservas (
    id_reserva SERIAL PRIMARY KEY,
    id_usuario INT NOT NULL REFERENCES usuarios(id_usuario),
    numero_habitacion INT NOT NULL REFERENCES habitaciones(numero),
    fecha_entrada DATE NOT NULL,
    fecha_salida DATE NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'confirmada',
    CHECK (fecha_salida > fecha_entrada)
);

CREATE INDEX idx_reservas_habitacion_fechas
    ON reservas (numero_habitacion, fecha_entrada, fecha_salida);

CREATE TABLE pagos (
    id_pago SERIAL PRIMARY KEY,
    id_reserva INT NOT NULL REFERENCES reservas(id_reserva),
    metodo_pago VARCHAR(30) NOT NULL,
    valor NUMERIC(12,2) NOT NULL,
    fecha_pago DATE NOT NULL,
    estado VARCHAR(20) NOT NULL
);

-- Habitaciones de ejemplo (puedes borrarlas desde la app o aqui)
INSERT INTO habitaciones (numero, id_tipo, precio, estado) VALUES
    (101, 1, 120000, 'disponible'),
    (102, 2, 180000, 'disponible'),
    (201, 3, 300000, 'disponible');