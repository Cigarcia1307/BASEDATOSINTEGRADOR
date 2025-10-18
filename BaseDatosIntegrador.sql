use BaseDatosIntegrador;
USE BaseDatosIntegrador;
SHOW TABLES;
USE BaseDatosIntegrador;
SHOW TABLES;

INSERT INTO Paciente(
id_paciente, nombre, apellido, dni, fecha_nacimiento, sexo, telefono, domicilio)
VALUES ( 1, 'Pedro','Gomez','310955025','1985-10-25','M','3513698541','Suipacha 123'
);

SELECT * FROM Paciente;
INSERT INTO Paciente(
id_paciente, nombre, apellido, dni, fecha_nacimiento, sexo, telefono, domicilio)
VALUES ( 10, 'Lorena','Martinez','20658748','1977-10-31','F','3513587441','San Lorenzo 385'
);
SELECT * FROM Paciente;
DESCRIBE `Historia Clinica`;
INSERT INTO Paciente(
id_paciente, nombre, apellido, dni, fecha_nacimiento, sexo, telefono, domicilio)
VALUES ( 11, 'Laura','Maz','35657748','1988-01-04','F','011515478596','Buenos Aires 4152'
);
INSERT INTO `Historia Clinica` (
  id_historia, fecha_alta, detalle, id_paciente, Paciente_id_paciente
) VALUES (
  4, '2023-01-10', 'Paciente con dolor abdominal, se deriva a ecografía abdominal.', 10, 10
);
INSERT INTO `Historia Clinica` (
  id_historia, fecha_alta, detalle, id_paciente, Paciente_id_paciente
) VALUES (
  5, '2019-10-10', 'Paciente con fractura.', 11, 11
);
DESCRIBE Consulta;
INSERT INTO Consulta (
  fecha_consulta, detalle, id_historia
) VALUES (
  '2023-01-12', 'Dolor abdominal agudo. Se indica ecografía.', 4
);
INSERT INTO Consulta (
  fecha_consulta, detalle, id_historia
) VALUES (
  '2023-01-20', 'Revisión de ecografía. No se detectan anomalías.', 4
  );
 INSERT INTO Consulta (
  fecha_consulta, detalle, id_historia
) VALUES (
  '2023-02-20', 'Cefalea persistente. Se indica resonancia magnética.', 5
); 
SELECT * FROM Consulta;
SELECT * FROM Paciente;
SELECT * FROM `Historia Clinica`;
SELECT * FROM Consulta;
SHOW TABLES;
DESCRIBE paciente;
DESCRIBE `historia clinica`;
DESCRIBE consulta;
CREATE TABLE IF NOT EXISTS nombres_semilla (
  id_nombre INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL
);

INSERT INTO nombres_semilla (nombre)
VALUES 
('Lucía'), ('Martín'), ('Sofía'), ('Juan'), ('Valentina'), ('Carlos'), ('Ana'), ('Pedro'), ('María'), ('Diego'),
('Camila'), ('Mateo'), ('Julieta'), ('Tomás'), ('Agustina'), ('Facundo'), ('Florencia'), ('Nicolás'), ('Milagros'),
 ('Joaquín');
CREATE TABLE IF NOT EXISTS apellidos_semilla (
  id_apellido INT AUTO_INCREMENT PRIMARY KEY,
  apellido VARCHAR(50) NOT NULL
);

INSERT INTO apellidos_semilla (apellido)
VALUES 
('Lopez'), ('Martínez'), ('Sosa'), ('Juanes'), ('Volvo'), ('Ronaldo'), ('Messi'), ('Garcia'), ('Marquez'), ('Del Campillo'),
('Cortez'), ('Saieg'), ('Icardi'), ('Suarez'), ('Echevarria'), ('Acosta'), ('Carraresi'), ('Bustos'), ('Solsona'),
 ('Luna');
CREATE TABLE IF NOT EXISTS historia_semilla (
  id_historia_semilla INT AUTO_INCREMENT PRIMARY KEY,
  detalle TEXT NOT NULL
);

INSERT INTO historia_semilla (detalle)
VALUES 
('Paciente con antecedentes de hipertensión. Se indica control mensual.'),
('Paciente sin antecedentes relevantes. Se realiza chequeo general.'),
('Paciente con cefalea persistente. Se solicita resonancia magnética.'),
('Paciente con dolor abdominal. Se indica ecografía.'),
('Paciente con alergia estacional. Se prescribe antihistamínico.'),
('Paciente post cirugía. Se realiza seguimiento clínico.'),
('Paciente pediátrico. Se indica vacunación y control nutricional.'),
('Paciente con fiebre sin causa aparente. Se solicita laboratorio.'),
('Paciente con dolor lumbar. Se prescribe antiinflamatorio.'),
('Paciente con antecedentes de diabetes. Se indica control endocrinológico.');
SHOW TABLES LIKE 'detalle_semillas';

INSERT INTO `historia clinica` (
  id_historia, fecha_alta, detalle, id_paciente, Paciente_id_paciente
)
SELECT
  p.id_paciente,
  DATE_ADD('2022-01-01', INTERVAL FLOOR(RAND() * 700) DAY),
  hs.detalle,
  p.id_paciente,
  p.id_paciente
FROM paciente p
JOIN historia_semilla hs ON hs.id_historia_semilla = (MOD(p.id_paciente, 10) + 1)
WHERE NOT EXISTS (
  SELECT 1 FROM `historia clinica` hc WHERE hc.id_historia = p.id_paciente
);
SELECT * FROM `historia clinica`;

INSERT INTO paciente (
  id_paciente, nombre, apellido, dni, fecha_nacimiento, sexo, telefono, domicilio
)
SELECT
  id_paciente, nombre, apellido, dni, fecha_nacimiento, sexo, telefono, domicilio
FROM (
  SELECT
    ROW_NUMBER() OVER () AS id_paciente,
    n.nombre,
    a.apellido,
    LPAD(FLOOR(RAND() * 100000000), 8, '3') AS dni,
    DATE_ADD('1970-01-01', INTERVAL FLOOR(RAND() * 18000) DAY) AS fecha_nacimiento,
    CASE WHEN RAND() < 0.5 THEN 'F' ELSE 'M' END AS sexo,
    CONCAT('351', FLOOR(RAND() * 10000000)) AS telefono,
    CONCAT('Calle ', FLOOR(RAND() * 999)) AS domicilio
  FROM nombres_semilla n
  CROSS JOIN apellidos_semilla a
  LIMIT 100000
) AS nuevos
WHERE NOT EXISTS (
  SELECT 1 FROM paciente p WHERE p.id_paciente = nuevos.id_paciente
);
SELECT COUNT(*) AS total_pacientes FROM paciente;
SELECT COUNT(*) AS total_pacientes FROM paciente;
SELECT COUNT(*) 
FROM paciente 
WHERE id_paciente IN (
  SELECT id_paciente FROM `historia clinica`
);
INSERT INTO `historia clinica` (
  id_historia, fecha_alta, detalle, id_paciente, Paciente_id_paciente
)
SELECT
  p.id_paciente,
  DATE_ADD('2022-01-01', INTERVAL FLOOR(RAND() * 700) DAY),
  hs.detalle,
  p.id_paciente,
  p.id_paciente
FROM paciente p
JOIN (
  SELECT 
    id_historia_semilla, 
    detalle,
    ROW_NUMBER() OVER () AS fila
  FROM historia_semilla
) hs ON MOD(p.id_paciente, 10) = MOD(hs.fila, 10)
WHERE NOT EXISTS (
  SELECT 1 FROM `historia clinica` hc WHERE hc.id_historia = p.id_paciente
);
SELECT COUNT(*) AS total_historias FROM `historia clinica`;
INSERT INTO `historia clinica` (
  id_historia, fecha_alta, detalle, id_paciente, Paciente_id_paciente
)
SELECT
  p.id_paciente,
  DATE_ADD('2022-01-01', INTERVAL FLOOR(RAND() * 700) DAY),
  hs.detalle,
  p.id_paciente,
  p.id_paciente
FROM paciente p
JOIN historia_semilla hs ON hs.id_historia_semilla = (p.id_paciente MOD 10) + 1
WHERE NOT EXISTS (
  SELECT 1 FROM `historia clinica` hc WHERE hc.id_historia = p.id_paciente
);
SELECT COUNT(*) FROM `historia clinica`;
SELECT COUNT(*) AS pacientes_con_historia
FROM paciente
WHERE id_paciente IN (
  SELECT id_paciente FROM `historia clinica`
);

SELECT COUNT(*) AS pacientes_sin_historia
FROM paciente
WHERE id_paciente NOT IN (
  SELECT id_paciente FROM `historia clinica`
);

SELECT p.id_paciente, hs.id_historia_semilla, hs.detalle
FROM paciente p
JOIN historia_semilla hs ON hs.id_historia_semilla = (p.id_paciente MOD 10) + 1
LIMIT 10;
INSERT INTO `historia clinica` (
  id_historia, fecha_alta, detalle, id_paciente, Paciente_id_paciente
)
SELECT
  p.id_paciente,
  DATE_ADD('2022-01-01', INTERVAL FLOOR(RAND() * 700) DAY),
  hs.detalle,
  p.id_paciente,
  p.id_paciente
FROM paciente p
LEFT JOIN `historia clinica` hc ON p.id_paciente = hc.id_paciente
JOIN historia_semilla hs ON hs.id_historia_semilla = (p.id_paciente MOD 10) + 1
WHERE hc.id_paciente IS NULL;

SELECT id_paciente
FROM paciente
WHERE id_paciente IN (
  SELECT id_historia FROM `historia clinica`
);
  INSERT INTO `historia clinica` (
  id_historia, fecha_alta, detalle, id_paciente, Paciente_id_paciente
)
SELECT
  p.id_paciente,
  DATE_ADD('2022-01-01', INTERVAL FLOOR(RAND() * 700) DAY),
  hs.detalle,
  p.id_paciente,
  p.id_paciente
FROM paciente p
JOIN historia_semilla hs ON hs.id_historia_semilla = (p.id_paciente MOD 10) + 1
WHERE NOT EXISTS (
  SELECT 1 FROM `historia clinica` hc WHERE hc.id_historia = p.id_paciente
);
SELECT COUNT(*) FROM `historia clinica`;
SELECT p.id_paciente
FROM paciente p
LEFT JOIN `historia clinica` hc ON p.id_paciente = hc.id_paciente
WHERE hc.id_paciente IS NULL
LIMIT 10;
SHOW TABLES;
SELECT * FROM paciente LIMIT 10;
SELECT * FROM `historia clinica` LIMIT 10;
SELECT * FROM consulta LIMIT 10;
SELECT * FROM nombres_semilla;
SELECT * FROM apellidos_semilla;
SELECT * FROM historia_semilla;
SELECT COUNT(*) AS pacientes_sin_historia

USE BaseDatosIntegrador;
SELECT * FROM paciente LIMIT 10;
SELECT * FROM `historia clinica` LIMIT 10;
SELECT * FROM consulta LIMIT 10;
SELECT * FROM nombres_semilla;
SELECT * FROM apellidos_semilla;
SELECT * FROM historia_semilla;


SELECT COUNT(*) AS total_pacientes FROM paciente;
SELECT COUNT(*) AS total_historias FROM `historia clinica`;
SELECT COUNT(*) AS total_consultas FROM consulta;
DESCRIBE consulta;
DELETE FROM consulta
WHERE id_historia IS NULL
  AND fecha_consulta IS NULL
  AND detalle IS NULL;
  SELECT COUNT(*) FROM consulta
WHERE id_historia IS NULL
  AND fecha_consulta IS NULL
  AND detalle IS NULL;
SELECT COUNT(*) FROM paciente;         
SELECT COUNT(*) FROM `historia clinica`; 
SELECT COUNT(*) FROM consulta;         
SELECT * FROM consulta
WHERE id_historia NOT IN (
  SELECT id_historia FROM historia_clinica
);

USE basedatosintegrador;
SHOW TABLES;
SELECT COUNT(*) FROM consulta
WHERE id_historia NOT IN (
  SELECT id_historia FROM `historia clinica`
);

SELECT * FROM `historia clinica`
WHERE id_paciente NOT IN (
  SELECT id_paciente FROM paciente
);
DESCRIBE `historia clinica`;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM `historia clinica`
WHERE Paciente_id_paciente NOT IN (
  SELECT id_paciente FROM paciente
);
SELECT COUNT(*) FROM `historia clinica`
LEFT JOIN paciente ON `historia clinica`.Paciente_id_paciente = paciente.id_paciente
WHERE paciente.id_paciente IS NULL;
SET SQL_SAFE_UPDATES = 1;
SELECT COUNT(*) FROM paciente;
SELECT COUNT(*) FROM `historia clinica`;
SELECT COUNT(*) FROM consulta;
SELECT COUNT(*) FROM `historia clinica`
LEFT JOIN paciente ON `historia clinica`.Paciente_id_paciente = paciente.id_paciente
WHERE paciente.id_paciente IS NULL;

SELECT COUNT(*) FROM consulta
LEFT JOIN `historia clinica` ON consulta.id_historia = `historia clinica`.id_historia
WHERE `historia clinica`.id_historia IS NULL;
SELECT id_paciente FROM `historia clinica`
GROUP BY id_paciente
HAVING COUNT(*) > 1;

SELECT id_historia, COUNT(*) AS cantidad_consultas
FROM consulta
GROUP BY id_historia
ORDER BY cantidad_consultas DESC
LIMIT 5;
SELECT COUNT(*) FROM paciente
WHERE id_paciente NOT IN (
  SELECT Paciente_id_paciente FROM `historia clinica`
);


















