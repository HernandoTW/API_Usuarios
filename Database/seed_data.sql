-- Insertar datos de prueba para países
INSERT INTO countries (name) VALUES 
('Colombia'),
('México'),
('Argentina');

-- Insertar departamentos/provincias
INSERT INTO departments (name, country_id) VALUES 
('Bogotá D.C.', 1),
('Antioquia', 1),
('Valle del Cauca', 1),
('Ciudad de México', 2),
('Jalisco', 2),
('Buenos Aires', 3);

-- Insertar municipios/ciudades
INSERT INTO municipalities (name, department_id) VALUES 
('Bogotá', 1),
('Medellín', 2),
('Cali', 3),
('Ciudad de México', 4),
('Guadalajara', 5),
('La Plata', 6);