CREATE TABLE planes (
  id_plan SERIAL PRIMARY KEY,
  nombre VARCHAR(30) NOT NULL,
  duracion_dias INTEGER NOT NULL,
  precio INTEGER NOT NULL
);

CREATE TABLE formas_pago (
  id_forma_pago SERIAL PRIMARY KEY,
  nombre VARCHAR(30) NOT NULL
);

CREATE TABLE socios (
  id_socio SERIAL PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  cedula VARCHAR(15) UNIQUE NOT NULL,
  telefono VARCHAR(20),
  fecha_ingreso DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE pagos (
  id_pago SERIAL PRIMARY KEY,
  id_socio INTEGER NOT NULL REFERENCES socios(id_socio),
  id_plan INTEGER NOT NULL REFERENCES planes(id_plan),
  id_forma_pago INTEGER NOT NULL REFERENCES formas_pago(id_forma_pago),
  monto INTEGER NOT NULL,
  fecha_pago DATE NOT NULL DEFAULT CURRENT_DATE,
  fecha_vencimiento DATE NOT NULL
);

CREATE TABLE asistencia (
  id_asistencia SERIAL PRIMARY KEY,
  id_socio INTEGER NOT NULL REFERENCES socios(id_socio),
  fecha_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO planes (nombre, duracion_dias, precio) VALUES
('Diario', 1, 25000),
('Semanal', 7, 60000),
('Quincenal', 15, 95000),
('Mensual', 30, 170000);

INSERT INTO formas_pago (nombre) VALUES
('Tarjeta de credito'),
('Tarjeta de debito'),
('QR'),
('Efectivo'),
('Transferencia');
