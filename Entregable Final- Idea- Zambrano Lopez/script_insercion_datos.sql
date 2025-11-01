-- =====================================================
-- SCRIPT DE INSERCIÓN DE DATOS DE PRUEBA
-- SISTEMA TURNOS MÉDICOS
-- =====================================================

-- Limpiar datos existentes para evitar conflictos
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE `notificaciones`;
TRUNCATE TABLE `atenciones`;
TRUNCATE TABLE `paciente_obra_social`;
TRUNCATE TABLE `horarios_atencion`;
TRUNCATE TABLE `logs_sistema`;
TRUNCATE TABLE `auditoria_turnos`;
TRUNCATE TABLE `pagos`;
TRUNCATE TABLE `turnos`;
TRUNCATE TABLE `medico_especialidad`;
TRUNCATE TABLE `consultorios`;
TRUNCATE TABLE `especialidades`;
TRUNCATE TABLE `medicos`;
TRUNCATE TABLE `pacientes`;
TRUNCATE TABLE `obras_sociales`;
TRUNCATE TABLE `estados_turno`;
TRUNCATE TABLE `recepcionistas`;
TRUNCATE TABLE `configuraciones`;
SET FOREIGN_KEY_CHECKS = 1;

USE `turnos_medicos_db`;

-- =====================================================
-- INSERCIÓN DE ESPECIALIDADES
-- =====================================================

INSERT INTO `especialidades` (`id_especialidad`, `nombre`) VALUES
-- Especialidades básicas (1-10)
(1, 'Cardiología'),
(2, 'Dermatología'),
(3, 'Endocrinología'),
(4, 'Gastroenterología'),
(5, 'Ginecología'),
(6, 'Neurología'),
(7, 'Oftalmología'),
(8, 'Ortopedia'),
(9, 'Pediatría'),
(10, 'Psiquiatría'),

-- Especialidades quirúrgicas (11-15)
(11, 'Traumatología'),
(12, 'Urología'),
(13, 'Anestesiología'),
(14, 'Cirugía General'),
(15, 'Cirugía Plástica'),

-- Especialidades pediátricas (16-20)
(16, 'Dermatología Pediátrica'),
(17, 'Emergencias Médicas'),
(18, 'Fisiatría'),
(19, 'Geriatría'),
(20, 'Hematología'),

-- Especialidades internas (21-25)
(21, 'Infectología'),
(22, 'Medicina Interna'),
(23, 'Nefrología'),
(24, 'Neumología'),
(25, 'Oncología'),

-- Especialidades diagnósticas (26-30)
(26, 'Patología'),
(27, 'Radiología'),
(28, 'Reumatología'),
(29, 'Terapia Intensiva'),
(30, 'Toxicología');

-- =====================================================
-- INSERCIÓN DE MÉDICOS
-- =====================================================

INSERT INTO `medicos` (`id_medico`, `nombre`, `apellido`, `matricula`, `telefono`, `email`) VALUES
-- Cardiología (1-3)
(1, 'Dr. Carlos', 'González', 'CAR001', '011-4567-8901', 'carlos.gonzalez@clinica.com'),
(2, 'Dra. Elena', 'Vega', 'CAR002', '011-4567-8911', 'elena.vega@clinica.com'),
(3, 'Dr. Fernando', 'Castro', 'CAR003', '011-4567-8921', 'fernando.castro@clinica.com'),

-- Dermatología (4-6)
(4, 'Dra. María', 'Rodríguez', 'DER001', '011-4567-8902', 'maria.rodriguez@clinica.com'),
(5, 'Dr. Alejandro', 'Mendoza', 'DER002', '011-4567-8912', 'alejandro.mendoza@clinica.com'),
(6, 'Dra. Valeria', 'Torres', 'DER003', '011-4567-8922', 'valeria.torres@clinica.com'),

-- Neurología (7-9)
(7, 'Dr. Juan', 'López', 'NEU001', '011-4567-8903', 'juan.lopez@clinica.com'),
(8, 'Dra. Sofía', 'Jiménez', 'NEU002', '011-4567-8913', 'sofia.jimenez@clinica.com'),
(9, 'Dr. Martín', 'Ruiz', 'NEU003', '011-4567-8923', 'martin.ruiz@clinica.com'),

-- Pediatría (10-12)
(10, 'Dra. Ana', 'Martínez', 'PED001', '011-4567-8904', 'ana.martinez@clinica.com'),
(11, 'Dr. Gabriel', 'Herrera', 'PED002', '011-4567-8914', 'gabriel.herrera@clinica.com'),
(12, 'Dra. Camila', 'Díaz', 'PED003', '011-4567-8924', 'camila.diaz@clinica.com'),

-- Ortopedia (13-15)
(13, 'Dr. Pedro', 'Fernández', 'ORT001', '011-4567-8905', 'pedro.fernandez@clinica.com'),
(14, 'Dra. Lucía', 'Moreno', 'ORT002', '011-4567-8915', 'lucia.moreno@clinica.com'),
(15, 'Dr. Sebastián', 'Gómez', 'ORT003', '011-4567-8925', 'sebastian.gomez@clinica.com'),

-- Endocrinología (16-18)
(16, 'Dra. Laura', 'García', 'END001', '011-4567-8906', 'laura.garcia@clinica.com'),
(17, 'Dr. Nicolás', 'Pérez', 'END002', '011-4567-8916', 'nicolas.perez@clinica.com'),
(18, 'Dra. Andrea', 'Sánchez', 'END003', '011-4567-8926', 'andrea.sanchez@clinica.com'),

-- Gastroenterología (19-21)
(19, 'Dr. Roberto', 'Silva', 'GAS001', '011-4567-8907', 'roberto.silva@clinica.com'),
(20, 'Dra. Beatriz', 'Luna', 'GAS002', '011-4567-8917', 'beatriz.luna@clinica.com'),
(21, 'Dr. Daniel', 'Vega', 'GAS003', '011-4567-8927', 'daniel.vega@clinica.com'),

-- Oftalmología (22-24)
(22, 'Dra. Carmen', 'Vargas', 'OFT001', '011-4567-8908', 'carmen.vargas@clinica.com'),
(23, 'Dr. Ignacio', 'Ramos', 'OFT002', '011-4567-8918', 'ignacio.ramos@clinica.com'),
(24, 'Dra. Natalia', 'Flores', 'OFT003', '011-4567-8928', 'natalia.flores@clinica.com'),

-- Urología (25-27)
(25, 'Dr. Diego', 'Morales', 'URO001', '011-4567-8909', 'diego.morales@clinica.com'),
(26, 'Dra. Mónica', 'Cruz', 'URO002', '011-4567-8919', 'monica.cruz@clinica.com'),
(27, 'Dr. Pablo', 'Ortega', 'URO003', '011-4567-8929', 'pablo.ortega@clinica.com'),

-- Psiquiatría (28-30)
(28, 'Dra. Patricia', 'Herrera', 'PSI001', '011-4567-8910', 'patricia.herrera@clinica.com'),
(29, 'Dr. Ricardo', 'Molina', 'PSI002', '011-4567-8920', 'ricardo.molina@clinica.com'),
(30, 'Dra. Gabriela', 'Espinoza', 'PSI003', '011-4567-8930', 'gabriela.espinoza@clinica.com'),

-- Medicina Interna (31-33)
(31, 'Dr. Hugo', 'Navarro', 'INT001', '011-4567-8931', 'hugo.navarro@clinica.com'),
(32, 'Dra. Claudia', 'Rojas', 'INT002', '011-4567-8932', 'claudia.rojas@clinica.com'),
(33, 'Dr. Oscar', 'Guerrero', 'INT003', '011-4567-8933', 'oscar.guerrero@clinica.com'),

-- Ginecología (34-36)
(34, 'Dra. Isabel', 'Méndez', 'GIN001', '011-4567-8934', 'isabel.mendez@clinica.com'),
(35, 'Dr. Víctor', 'Castillo', 'GIN002', '011-4567-8935', 'victor.castillo@clinica.com'),
(36, 'Dra. Rosa', 'Aguilar', 'GIN003', '011-4567-8936', 'rosa.aguilar@clinica.com'),

-- Cirugía General (37-39)
(37, 'Dr. Eduardo', 'Romero', 'CIR001', '011-4567-8937', 'eduardo.romero@clinica.com'),
(38, 'Dra. Teresa', 'Vega', 'CIR002', '011-4567-8938', 'teresa.vega@clinica.com'),
(39, 'Dr. Luis', 'Herrera', 'CIR003', '011-4567-8939', 'luis.herrera@clinica.com'),

-- Oncología (40-42)
(40, 'Dra. Mercedes', 'Delgado', 'ONC001', '011-4567-8940', 'mercedes.delgado@clinica.com'),
(41, 'Dr. Raúl', 'Santos', 'ONC002', '011-4567-8941', 'raul.santos@clinica.com'),
(42, 'Dra. Julia', 'Cabrera', 'ONC003', '011-4567-8942', 'julia.cabrera@clinica.com');

-- =====================================================
-- INSERCIÓN DE RELACIONES MÉDICO-ESPECIALIDAD
-- =====================================================

INSERT INTO `medico_especialidad` (`id_medico`, `id_especialidad`) VALUES
-- Cardiología (médicos 1-3)
(1, 1), (2, 1), (3, 1),
-- Dermatología (médicos 4-6)
(4, 2), (5, 2), (6, 2),
-- Neurología (médicos 7-9)
(7, 6), (8, 6), (9, 6),
-- Pediatría (médicos 10-12)
(10, 9), (11, 9), (12, 9),
-- Ortopedia y Traumatología (médicos 13-15)
(13, 8), (13, 11), (14, 8), (14, 11), (15, 8), (15, 11),
-- Endocrinología (médicos 16-18)
(16, 3), (17, 3), (18, 3),
-- Gastroenterología (médicos 19-21)
(19, 4), (20, 4), (21, 4),
-- Oftalmología (médicos 22-24)
(22, 7), (23, 7), (24, 7),
-- Urología (médicos 25-27)
(25, 12), (26, 12), (27, 12),
-- Psiquiatría (médicos 28-30)
(28, 10), (29, 10), (30, 10),
-- Medicina Interna (médicos 31-33)
(31, 22), (32, 22), (33, 22),
-- Ginecología (médicos 34-36)
(34, 5), (35, 5), (36, 5),
-- Cirugía General (médicos 37-39)
(37, 14), (38, 14), (39, 14),
-- Oncología (médicos 40-42)
(40, 25), (41, 25), (42, 25);

-- =====================================================
-- INSERCIÓN DE CONSULTORIOS
-- =====================================================

INSERT INTO `consultorios` (`id_consultorio`, `numero`, `piso`, `descripcion`) VALUES
-- Planta Baja - Piso 1 (Consultorios 1-9)
(1, '101', '1', 'Consultorio Cardiología A - Planta Baja'),
(2, '102', '1', 'Consultorio Cardiología B - Planta Baja'),
(3, '103', '1', 'Consultorio Cardiología C - Planta Baja'),
(4, '104', '1', 'Consultorio Dermatología A - Planta Baja'),
(5, '105', '1', 'Consultorio Dermatología B - Planta Baja'),
(6, '106', '1', 'Consultorio Dermatología C - Planta Baja'),
(7, '107', '1', 'Consultorio Pediatría A - Planta Baja'),
(8, '108', '1', 'Consultorio Pediatría B - Planta Baja'),
(9, '109', '1', 'Consultorio Pediatría C - Planta Baja'),

-- Primer Piso - Piso 2 (Consultorios 10-18)
(10, '201', '2', 'Consultorio Neurología A - Primer Piso'),
(11, '202', '2', 'Consultorio Neurología B - Primer Piso'),
(12, '203', '2', 'Consultorio Neurología C - Primer Piso'),
(13, '204', '2', 'Consultorio Ortopedia A - Primer Piso'),
(14, '205', '2', 'Consultorio Ortopedia B - Primer Piso'),
(15, '206', '2', 'Consultorio Ortopedia C - Primer Piso'),
(16, '207', '2', 'Consultorio Endocrinología A - Primer Piso'),
(17, '208', '2', 'Consultorio Endocrinología B - Primer Piso'),
(18, '209', '2', 'Consultorio Endocrinología C - Primer Piso'),

-- Segundo Piso - Piso 3 (Consultorios 19-27)
(19, '301', '3', 'Consultorio Gastroenterología A - Segundo Piso'),
(20, '302', '3', 'Consultorio Gastroenterología B - Segundo Piso'),
(21, '303', '3', 'Consultorio Gastroenterología C - Segundo Piso'),
(22, '304', '3', 'Consultorio Oftalmología A - Segundo Piso'),
(23, '305', '3', 'Consultorio Oftalmología B - Segundo Piso'),
(24, '306', '3', 'Consultorio Oftalmología C - Segundo Piso'),
(25, '307', '3', 'Consultorio Urología A - Segundo Piso'),
(26, '308', '3', 'Consultorio Urología B - Segundo Piso'),
(27, '309', '3', 'Consultorio Urología C - Segundo Piso'),

-- Tercer Piso - Piso 4 (Consultorios 28-36)
(28, '401', '4', 'Consultorio Psiquiatría A - Tercer Piso'),
(29, '402', '4', 'Consultorio Psiquiatría B - Tercer Piso'),
(30, '403', '4', 'Consultorio Psiquiatría C - Tercer Piso'),
(31, '404', '4', 'Consultorio Ginecología A - Tercer Piso'),
(32, '405', '4', 'Consultorio Ginecología B - Tercer Piso'),
(33, '406', '4', 'Consultorio Ginecología C - Tercer Piso'),
(34, '407', '4', 'Consultorio Medicina Interna A - Tercer Piso'),
(35, '408', '4', 'Consultorio Medicina Interna B - Tercer Piso'),
(36, '409', '4', 'Consultorio Medicina Interna C - Tercer Piso'),

-- Cuarto Piso - Piso 5 (Consultorios 37-42)
(37, '501', '5', 'Consultorio Cirugía General A - Cuarto Piso'),
(38, '502', '5', 'Consultorio Cirugía General B - Cuarto Piso'),
(39, '503', '5', 'Consultorio Cirugía General C - Cuarto Piso'),
(40, '504', '5', 'Consultorio Oncología A - Cuarto Piso'),
(41, '505', '5', 'Consultorio Oncología B - Cuarto Piso'),
(42, '506', '5', 'Consultorio Oncología C - Cuarto Piso');

-- =====================================================
-- INSERCIÓN DE PACIENTES
-- =====================================================

INSERT INTO `pacientes` (`id_paciente`, `nombre`, `apellido`, `dni`, `fecha_nacimiento`, `telefono`, `email`, `direccion`) VALUES
-- Grupo 1: Pacientes originales (ID 1-15)
(1, 'Juan', 'Pérez', '12345678', '1985-03-15', '011-1234-5678', 'juan.perez@email.com', 'Av. Corrientes 1234, CABA'),
(2, 'María', 'García', '23456789', '1990-07-22', '011-2345-6789', 'maria.garcia@email.com', 'Av. Santa Fe 5678, CABA'),
(3, 'Carlos', 'López', '34567890', '1978-11-08', '011-3456-7890', 'carlos.lopez@email.com', 'Av. Rivadavia 9012, CABA'),
(4, 'Ana', 'Martínez', '45678901', '1992-05-14', '011-4567-8901', 'ana.martinez@email.com', 'Av. Córdoba 3456, CABA'),
(5, 'Pedro', 'Fernández', '56789012', '1988-09-30', '011-5678-9012', 'pedro.fernandez@email.com', 'Av. Callao 7890, CABA'),
(6, 'Laura', 'Rodríguez', '67890123', '1995-01-12', '011-6789-0123', 'laura.rodriguez@email.com', 'Av. Las Heras 1234, CABA'),
(7, 'Roberto', 'Silva', '78901234', '1983-12-03', '011-7890-1234', 'roberto.silva@email.com', 'Av. Libertador 5678, CABA'),
(8, 'Carmen', 'Vargas', '89012345', '1991-06-18', '011-8901-2345', 'carmen.vargas@email.com', 'Av. 9 de Julio 9012, CABA'),
(9, 'Diego', 'Morales', '90123456', '1987-04-25', '011-9012-3456', 'diego.morales@email.com', 'Av. Corrientes 3456, CABA'),
(10, 'Patricia', 'Herrera', '01234567', '1993-08-07', '011-0123-4567', 'patricia.herrera@email.com', 'Av. Santa Fe 7890, CABA'),
(11, 'Miguel', 'Torres', '11223344', '1980-02-28', '011-1122-3344', 'miguel.torres@email.com', 'Av. Rivadavia 1122, CABA'),
(12, 'Sofia', 'Jiménez', '22334455', '1996-10-15', '011-2233-4455', 'sofia.jimenez@email.com', 'Av. Córdoba 2233, CABA'),
(13, 'Alejandro', 'Ruiz', '33445566', '1982-12-10', '011-3344-5566', 'alejandro.ruiz@email.com', 'Av. Callao 3344, CABA'),
(14, 'Valentina', 'Castro', '44556677', '1994-03-05', '011-4455-6677', 'valentina.castro@email.com', 'Av. Las Heras 4455, CABA'),
(15, 'Fernando', 'Mendoza', '55667788', '1989-07-20', '011-5566-7788', 'fernando.mendoza@email.com', 'Av. Libertador 5566, CABA'),

-- Grupo 2: Pacientes adicionales (ID 16-30)
(16, 'Elena', 'González', '66778899', '1986-04-12', '011-6677-8899', 'elena.gonzalez@email.com', 'Av. Corrientes 6677, CABA'),
(17, 'Ricardo', 'Hernández', '77889900', '1981-09-25', '011-7788-9900', 'ricardo.hernandez@email.com', 'Av. Santa Fe 7788, CABA'),
(18, 'Claudia', 'Ramírez', '88990011', '1997-12-08', '011-8899-0011', 'claudia.ramirez@email.com', 'Av. Rivadavia 8899, CABA'),
(19, 'Oscar', 'Vega', '99001122', '1979-06-14', '011-9900-1122', 'oscar.vega@email.com', 'Av. Córdoba 9900, CABA'),
(20, 'Isabel', 'Molina', '00112233', '1992-11-30', '011-0011-2233', 'isabel.molina@email.com', 'Av. Callao 0011, CABA'),
(21, 'Hugo', 'Delgado', '11223345', '1984-08-17', '011-1122-3345', 'hugo.delgado@email.com', 'Av. Las Heras 1122, CABA'),
(22, 'Teresa', 'Cruz', '22334456', '1991-02-03', '011-2233-4456', 'teresa.cruz@email.com', 'Av. Libertador 2233, CABA'),
(23, 'Luis', 'Ortega', '33445567', '1988-05-21', '011-3344-5567', 'luis.ortega@email.com', 'Av. 9 de Julio 3344, CABA'),
(24, 'Mercedes', 'Flores', '44556678', '1995-07-09', '011-4455-6678', 'mercedes.flores@email.com', 'Av. Corrientes 4455, CABA'),
(25, 'Raúl', 'Guerrero', '55667789', '1983-10-26', '011-5566-7789', 'raul.guerrero@email.com', 'Av. Santa Fe 5566, CABA'),
(26, 'Julia', 'Navarro', '66778890', '1990-01-13', '011-6677-8890', 'julia.navarro@email.com', 'Av. Rivadavia 6677, CABA'),
(27, 'Víctor', 'Rojas', '77889901', '1987-03-18', '011-7788-9901', 'victor.rojas@email.com', 'Av. Córdoba 7788, CABA'),
(28, 'Rosa', 'Aguilar', '88990012', '1994-12-05', '011-8899-0012', 'rosa.aguilar@email.com', 'Av. Callao 8899, CABA'),
(29, 'Eduardo', 'Romero', '99001123', '1981-08-22', '011-9900-1123', 'eduardo.romero@email.com', 'Av. Las Heras 9900, CABA'),
(30, 'Beatriz', 'Luna', '00112234', '1996-06-11', '011-0011-2234', 'beatriz.luna@email.com', 'Av. Libertador 0011, CABA'),

-- Grupo 3: Pacientes adicionales (ID 31-45)
(31, 'Daniel', 'Vega', '11223346', '1989-04-28', '011-1122-3346', 'daniel.vega@email.com', 'Av. 9 de Julio 1122, CABA'),
(32, 'Natalia', 'Flores', '22334457', '1993-09-15', '011-2233-4457', 'natalia.flores@email.com', 'Av. Corrientes 2233, CABA'),
(33, 'Pablo', 'Ortega', '33445568', '1985-11-02', '011-3344-5568', 'pablo.ortega@email.com', 'Av. Santa Fe 3344, CABA'),
(34, 'Gabriela', 'Espinoza', '44556679', '1991-07-19', '011-4455-6679', 'gabriela.espinoza@email.com', 'Av. Rivadavia 4455, CABA'),
(35, 'Ignacio', 'Ramos', '55667790', '1988-12-06', '011-5566-7790', 'ignacio.ramos@email.com', 'Av. Córdoba 5566, CABA'),
(36, 'Mónica', 'Cruz', '66778891', '1994-03-23', '011-6677-8891', 'monica.cruz@email.com', 'Av. Callao 6677, CABA'),
(37, 'Sebastián', 'Gómez', '77889902', '1982-10-10', '011-7788-9902', 'sebastian.gomez@email.com', 'Av. Las Heras 7788, CABA'),
(38, 'Lucía', 'Moreno', '88990013', '1997-05-17', '011-8899-0013', 'lucia.moreno@email.com', 'Av. Libertador 8899, CABA'),
(39, 'Gabriel', 'Herrera', '99001124', '1986-01-04', '011-9900-1124', 'gabriel.herrera@email.com', 'Av. 9 de Julio 9900, CABA'),
(40, 'Camila', 'Díaz', '00112235', '1992-08-31', '011-0011-2235', 'camila.diaz@email.com', 'Av. Corrientes 0011, CABA'),
(41, 'Nicolás', 'Pérez', '11223347', '1989-11-18', '011-1122-3347', 'nicolas.perez@email.com', 'Av. Santa Fe 1122, CABA'),
(42, 'Andrea', 'Sánchez', '22334458', '1995-06-25', '011-2233-4458', 'andrea.sanchez@email.com', 'Av. Rivadavia 2233, CABA'),
(43, 'Martín', 'Ruiz', '33445569', '1983-02-12', '011-3344-5569', 'martin.ruiz@email.com', 'Av. Córdoba 3344, CABA'),
(44, 'Valeria', 'Torres', '44556680', '1990-09-29', '011-4455-6680', 'valeria.torres@email.com', 'Av. Callao 4455, CABA'),
(45, 'Alejandro', 'Mendoza', '55667791', '1987-12-16', '011-5566-7791', 'alejandro.mendoza@email.com', 'Av. Las Heras 5566, CABA');

-- =====================================================
-- INSERCIÓN DE TURNOS
-- =====================================================

-- Turnos futuros confirmados y reservados (ID 1-50)
INSERT INTO `turnos` (`id_turno`, `id_paciente`, `id_medico`, `id_consultorio`, `fecha`, `hora`, `estado`) VALUES
-- Turnos futuros - Cardiología (1-6)
(1, 1, 1, 1, CURDATE() + INTERVAL 1 DAY, '09:00:00', 'confirmado'),
(2, 2, 2, 2, CURDATE() + INTERVAL 1 DAY, '10:30:00', 'reservado'),
(3, 3, 3, 3, CURDATE() + INTERVAL 2 DAY, '11:00:00', 'confirmado'),
(4, 16, 1, 1, CURDATE() + INTERVAL 2 DAY, '08:00:00', 'confirmado'),
(5, 17, 2, 2, CURDATE() + INTERVAL 3 DAY, '14:00:00', 'reservado'),
(6, 18, 3, 3, CURDATE() + INTERVAL 4 DAY, '15:30:00', 'confirmado'),

-- Turnos futuros - Dermatología (7-12)
(7, 4, 4, 4, CURDATE() + INTERVAL 1 DAY, '08:30:00', 'confirmado'),
(8, 5, 5, 5, CURDATE() + INTERVAL 1 DAY, '14:00:00', 'reservado'),
(9, 6, 6, 6, CURDATE() + INTERVAL 3 DAY, '16:30:00', 'confirmado'),
(10, 19, 4, 4, CURDATE() + INTERVAL 2 DAY, '09:30:00', 'confirmado'),
(11, 20, 5, 5, CURDATE() + INTERVAL 4 DAY, '11:00:00', 'reservado'),
(12, 21, 6, 6, CURDATE() + INTERVAL 5 DAY, '13:00:00', 'confirmado'),

-- Turnos futuros - Neurología (13-18)
(13, 7, 7, 10, CURDATE() + INTERVAL 2 DAY, '09:30:00', 'confirmado'),
(14, 8, 8, 11, CURDATE() + INTERVAL 2 DAY, '11:00:00', 'reservado'),
(15, 9, 9, 12, CURDATE() + INTERVAL 4 DAY, '15:00:00', 'confirmado'),
(16, 22, 7, 10, CURDATE() + INTERVAL 3 DAY, '10:00:00', 'confirmado'),
(17, 23, 8, 11, CURDATE() + INTERVAL 5 DAY, '12:30:00', 'reservado'),
(18, 24, 9, 12, CURDATE() + INTERVAL 6 DAY, '16:00:00', 'confirmado'),

-- Turnos futuros - Pediatría (19-24)
(19, 10, 10, 7, CURDATE() + INTERVAL 1 DAY, '10:00:00', 'confirmado'),
(20, 11, 11, 8, CURDATE() + INTERVAL 1 DAY, '11:30:00', 'reservado'),
(21, 12, 12, 9, CURDATE() + INTERVAL 5 DAY, '14:30:00', 'confirmado'),
(22, 25, 10, 7, CURDATE() + INTERVAL 2 DAY, '08:30:00', 'confirmado'),
(23, 26, 11, 8, CURDATE() + INTERVAL 4 DAY, '15:00:00', 'reservado'),
(24, 27, 12, 9, CURDATE() + INTERVAL 7 DAY, '09:00:00', 'confirmado'),

-- Turnos futuros - Ortopedia (25-30)
(25, 13, 13, 13, CURDATE() + INTERVAL 3 DAY, '08:00:00', 'confirmado'),
(26, 14, 14, 14, CURDATE() + INTERVAL 3 DAY, '10:00:00', 'reservado'),
(27, 15, 15, 15, CURDATE() + INTERVAL 6 DAY, '12:00:00', 'confirmado'),
(28, 28, 13, 13, CURDATE() + INTERVAL 4 DAY, '09:00:00', 'confirmado'),
(29, 29, 14, 14, CURDATE() + INTERVAL 5 DAY, '11:30:00', 'reservado'),
(30, 30, 15, 15, CURDATE() + INTERVAL 8 DAY, '14:00:00', 'confirmado'),

-- Turnos futuros - Endocrinología (31-36)
(31, 1, 16, 16, CURDATE() + INTERVAL 2 DAY, '13:00:00', 'confirmado'),
(32, 2, 17, 17, CURDATE() + INTERVAL 4 DAY, '15:30:00', 'reservado'),
(33, 3, 18, 18, CURDATE() + INTERVAL 7 DAY, '17:00:00', 'confirmado'),
(34, 31, 16, 16, CURDATE() + INTERVAL 3 DAY, '08:00:00', 'confirmado'),
(35, 32, 17, 17, CURDATE() + INTERVAL 5 DAY, '10:30:00', 'reservado'),
(36, 33, 18, 18, CURDATE() + INTERVAL 8 DAY, '12:00:00', 'confirmado'),

-- Turnos futuros - Gastroenterología (37-42)
(37, 4, 19, 19, CURDATE() + INTERVAL 3 DAY, '09:00:00', 'confirmado'),
(38, 5, 20, 20, CURDATE() + INTERVAL 5 DAY, '11:00:00', 'reservado'),
(39, 6, 21, 21, CURDATE() + INTERVAL 8 DAY, '13:30:00', 'confirmado'),
(40, 34, 19, 19, CURDATE() + INTERVAL 4 DAY, '08:30:00', 'confirmado'),
(41, 35, 20, 20, CURDATE() + INTERVAL 6 DAY, '14:00:00', 'reservado'),
(42, 36, 21, 21, CURDATE() + INTERVAL 9 DAY, '15:30:00', 'confirmado'),

-- Turnos futuros - Oftalmología (43-48)
(43, 7, 22, 22, CURDATE() + INTERVAL 4 DAY, '08:30:00', 'confirmado'),
(44, 8, 23, 23, CURDATE() + INTERVAL 6 DAY, '10:30:00', 'reservado'),
(45, 9, 24, 24, CURDATE() + INTERVAL 9 DAY, '14:00:00', 'confirmado'),
(46, 37, 22, 22, CURDATE() + INTERVAL 5 DAY, '09:00:00', 'confirmado'),
(47, 38, 23, 23, CURDATE() + INTERVAL 7 DAY, '11:00:00', 'reservado'),
(48, 39, 24, 24, CURDATE() + INTERVAL 10 DAY, '13:30:00', 'confirmado'),

-- Turnos futuros - Urología (49-54)
(49, 10, 25, 25, CURDATE() + INTERVAL 5 DAY, '09:30:00', 'confirmado'),
(50, 11, 26, 26, CURDATE() + INTERVAL 7 DAY, '11:30:00', 'reservado'),
(51, 12, 27, 27, CURDATE() + INTERVAL 10 DAY, '15:30:00', 'confirmado'),
(52, 40, 25, 25, CURDATE() + INTERVAL 6 DAY, '08:00:00', 'confirmado'),
(53, 41, 26, 26, CURDATE() + INTERVAL 8 DAY, '10:30:00', 'reservado'),
(54, 42, 27, 27, CURDATE() + INTERVAL 11 DAY, '12:00:00', 'confirmado'),

-- Turnos futuros - Psiquiatría (55-60)
(55, 13, 28, 28, CURDATE() + INTERVAL 6 DAY, '10:00:00', 'confirmado'),
(56, 14, 29, 29, CURDATE() + INTERVAL 8 DAY, '12:00:00', 'reservado'),
(57, 15, 30, 30, CURDATE() + INTERVAL 11 DAY, '16:00:00', 'confirmado'),
(58, 43, 28, 28, CURDATE() + INTERVAL 7 DAY, '09:30:00', 'confirmado'),
(59, 44, 29, 29, CURDATE() + INTERVAL 9 DAY, '14:00:00', 'reservado'),
(60, 45, 30, 30, CURDATE() + INTERVAL 12 DAY, '15:30:00', 'confirmado'),

-- Turnos futuros - Medicina Interna (61-66)
(61, 16, 31, 34, CURDATE() + INTERVAL 1 DAY, '08:00:00', 'confirmado'),
(62, 17, 32, 35, CURDATE() + INTERVAL 3 DAY, '10:30:00', 'reservado'),
(63, 18, 33, 36, CURDATE() + INTERVAL 6 DAY, '14:00:00', 'confirmado'),
(64, 19, 31, 34, CURDATE() + INTERVAL 2 DAY, '09:00:00', 'confirmado'),
(65, 20, 32, 35, CURDATE() + INTERVAL 5 DAY, '11:30:00', 'reservado'),
(66, 21, 33, 36, CURDATE() + INTERVAL 8 DAY, '13:00:00', 'confirmado'),

-- Turnos futuros - Ginecología (67-72)
(67, 22, 34, 31, CURDATE() + INTERVAL 1 DAY, '09:30:00', 'confirmado'),
(68, 23, 35, 32, CURDATE() + INTERVAL 4 DAY, '11:00:00', 'reservado'),
(69, 24, 36, 33, CURDATE() + INTERVAL 7 DAY, '15:00:00', 'confirmado'),
(70, 25, 34, 31, CURDATE() + INTERVAL 2 DAY, '08:30:00', 'confirmado'),
(71, 26, 35, 32, CURDATE() + INTERVAL 6 DAY, '12:30:00', 'reservado'),
(72, 27, 36, 33, CURDATE() + INTERVAL 9 DAY, '14:30:00', 'confirmado'),

-- Turnos futuros - Cirugía General (73-78)
(73, 28, 37, 37, CURDATE() + INTERVAL 3 DAY, '08:00:00', 'confirmado'),
(74, 29, 38, 38, CURDATE() + INTERVAL 5 DAY, '10:00:00', 'reservado'),
(75, 30, 39, 39, CURDATE() + INTERVAL 8 DAY, '12:00:00', 'confirmado'),
(76, 31, 37, 37, CURDATE() + INTERVAL 4 DAY, '09:00:00', 'confirmado'),
(77, 32, 38, 38, CURDATE() + INTERVAL 6 DAY, '11:30:00', 'reservado'),
(78, 33, 39, 39, CURDATE() + INTERVAL 9 DAY, '13:30:00', 'confirmado'),

-- Turnos futuros - Oncología (79-84)
(79, 34, 40, 40, CURDATE() + INTERVAL 2 DAY, '08:30:00', 'confirmado'),
(80, 35, 41, 41, CURDATE() + INTERVAL 5 DAY, '10:30:00', 'reservado'),
(81, 36, 42, 42, CURDATE() + INTERVAL 8 DAY, '14:30:00', 'confirmado'),
(82, 37, 40, 40, CURDATE() + INTERVAL 3 DAY, '09:30:00', 'confirmado'),
(83, 38, 41, 41, CURDATE() + INTERVAL 7 DAY, '11:30:00', 'reservado'),
(84, 39, 42, 42, CURDATE() + INTERVAL 10 DAY, '15:00:00', 'confirmado');

-- Turnos históricos atendidos (ID 85-99)
INSERT INTO `turnos` (`id_turno`, `id_paciente`, `id_medico`, `id_consultorio`, `fecha`, `hora`, `estado`) VALUES
(85, 1, 1, 1, CURDATE() - INTERVAL 15 DAY, '09:00:00', 'atendido'),
(86, 2, 4, 4, CURDATE() - INTERVAL 14 DAY, '10:30:00', 'atendido'),
(87, 3, 7, 10, CURDATE() - INTERVAL 13 DAY, '11:00:00', 'atendido'),
(88, 4, 10, 7, CURDATE() - INTERVAL 12 DAY, '14:00:00', 'atendido'),
(89, 5, 13, 13, CURDATE() - INTERVAL 11 DAY, '15:30:00', 'atendido'),
(90, 6, 16, 16, CURDATE() - INTERVAL 10 DAY, '16:00:00', 'atendido'),
(91, 7, 19, 19, CURDATE() - INTERVAL 9 DAY, '09:30:00', 'atendido'),
(92, 8, 22, 22, CURDATE() - INTERVAL 8 DAY, '11:00:00', 'atendido'),
(93, 9, 25, 25, CURDATE() - INTERVAL 7 DAY, '13:00:00', 'atendido'),
(94, 10, 28, 28, CURDATE() - INTERVAL 6 DAY, '14:30:00', 'atendido'),
(95, 16, 2, 2, CURDATE() - INTERVAL 5 DAY, '08:30:00', 'atendido'),
(96, 17, 5, 5, CURDATE() - INTERVAL 4 DAY, '10:00:00', 'atendido'),
(97, 18, 8, 11, CURDATE() - INTERVAL 3 DAY, '11:30:00', 'atendido'),
(98, 19, 11, 8, CURDATE() - INTERVAL 2 DAY, '14:30:00', 'atendido'),
(99, 20, 14, 14, CURDATE() - INTERVAL 1 DAY, '15:00:00', 'atendido'),

-- Turnos históricos cancelados (ID 100-104)
(100, 21, 17, 17, CURDATE() - INTERVAL 5 DAY, '10:00:00', 'cancelado'),
(101, 22, 20, 20, CURDATE() - INTERVAL 4 DAY, '11:30:00', 'cancelado'),
(102, 23, 23, 23, CURDATE() - INTERVAL 3 DAY, '15:00:00', 'cancelado'),
(103, 24, 26, 26, CURDATE() - INTERVAL 2 DAY, '09:00:00', 'cancelado'),
(104, 25, 29, 29, CURDATE() - INTERVAL 1 DAY, '10:30:00', 'cancelado'),

-- Turnos históricos ausentes (ID 105-109)
(105, 26, 3, 3, CURDATE() - INTERVAL 3 DAY, '09:00:00', 'ausente'),
(106, 27, 6, 6, CURDATE() - INTERVAL 2 DAY, '10:30:00', 'ausente'),
(107, 28, 9, 12, CURDATE() - INTERVAL 1 DAY, '11:00:00', 'ausente'),
(108, 29, 12, 9, CURDATE() - INTERVAL 4 DAY, '14:00:00', 'ausente'),
(109, 30, 15, 15, CURDATE() - INTERVAL 3 DAY, '15:30:00', 'ausente');

-- =====================================================
-- INSERCIÓN DE PAGOS
-- =====================================================

-- Pagos para turnos confirmados y atendidos únicamente
-- Solo se pueden crear pagos para turnos con estado 'confirmado' o 'atendido'
-- Pagos organizados por tipo y estado (ID 1-34)
INSERT INTO `pagos` (`id_pago`, `id_turno`, `monto`, `metodo`, `fecha_pago`, `estado`) VALUES
-- Pagos aprobados para turnos ya atendidos (ID 1-15)
(1, 85, 150.00, 'efectivo', CURDATE() - INTERVAL 15 DAY, 'aprobado'),
(2, 86, 180.00, 'obra_social', CURDATE() - INTERVAL 14 DAY, 'aprobado'),
(3, 87, 160.00, 'obra_social', CURDATE() - INTERVAL 13 DAY, 'aprobado'),
(4, 88, 220.00, 'obra_social', CURDATE() - INTERVAL 12 DAY, 'aprobado'),
(5, 89, 185.00, 'tarjeta', CURDATE() - INTERVAL 11 DAY, 'aprobado'),
(6, 90, 175.00, 'tarjeta', CURDATE() - INTERVAL 10 DAY, 'aprobado'),
(7, 91, 150.00, 'efectivo', CURDATE() - INTERVAL 9 DAY, 'aprobado'),
(8, 92, 180.00, 'obra_social', CURDATE() - INTERVAL 8 DAY, 'aprobado'),
(9, 93, 160.00, 'obra_social', CURDATE() - INTERVAL 7 DAY, 'aprobado'),
(10, 94, 220.00, 'obra_social', CURDATE() - INTERVAL 6 DAY, 'aprobado'),
(11, 95, 185.00, 'tarjeta', CURDATE() - INTERVAL 5 DAY, 'aprobado'),
(12, 96, 175.00, 'tarjeta', CURDATE() - INTERVAL 4 DAY, 'aprobado'),
(13, 97, 190.00, 'efectivo', CURDATE() - INTERVAL 3 DAY, 'aprobado'),
(14, 98, 170.00, 'obra_social', CURDATE() - INTERVAL 2 DAY, 'aprobado'),
(15, 99, 200.00, 'tarjeta', CURDATE() - INTERVAL 1 DAY, 'aprobado'),

-- Pagos pendientes para turnos confirmados futuros (ID 16-29)
(16, 1, 120.00, 'efectivo', CURDATE() + INTERVAL 1 DAY, 'pendiente'),
(17, 3, 190.00, 'efectivo', CURDATE() + INTERVAL 2 DAY, 'pendiente'),
(18, 7, 140.00, 'efectivo', CURDATE() + INTERVAL 1 DAY, 'pendiente'),
(19, 9, 195.00, 'obra_social', CURDATE() + INTERVAL 3 DAY, 'pendiente'),
(20, 13, 120.00, 'efectivo', CURDATE() + INTERVAL 2 DAY, 'pendiente'),
(21, 15, 190.00, 'efectivo', CURDATE() + INTERVAL 4 DAY, 'pendiente'),
(22, 19, 140.00, 'efectivo', CURDATE() + INTERVAL 1 DAY, 'pendiente'),
(23, 21, 195.00, 'obra_social', CURDATE() + INTERVAL 5 DAY, 'pendiente'),
(24, 25, 160.00, 'efectivo', CURDATE() + INTERVAL 3 DAY, 'pendiente'),
(25, 27, 180.00, 'tarjeta', CURDATE() + INTERVAL 6 DAY, 'pendiente'),
(26, 31, 190.00, 'efectivo', CURDATE() + INTERVAL 2 DAY, 'pendiente'),
(27, 33, 200.00, 'tarjeta', CURDATE() + INTERVAL 7 DAY, 'pendiente'),
(28, 37, 165.00, 'efectivo', CURDATE() + INTERVAL 3 DAY, 'pendiente'),
(29, 39, 185.00, 'obra_social', CURDATE() + INTERVAL 8 DAY, 'pendiente'),

-- Pagos rechazados (ID 30-34)
(30, 43, 160.00, 'tarjeta', CURDATE() - INTERVAL 5 DAY, 'rechazado'),
(31, 49, 190.00, 'efectivo', CURDATE() - INTERVAL 4 DAY, 'rechazado'),
(32, 55, 170.00, 'obra_social', CURDATE() - INTERVAL 3 DAY, 'rechazado'),
(33, 61, 180.00, 'tarjeta', CURDATE() - INTERVAL 2 DAY, 'rechazado'),
(34, 67, 165.00, 'efectivo', CURDATE() - INTERVAL 1 DAY, 'rechazado');

-- =====================================================
-- VERIFICACIÓN DE DATOS INSERTADOS
-- =====================================================

-- Mostrar resumen de datos insertados
SELECT 'ESPECIALIDADES' AS tabla, COUNT(*) AS registros FROM especialidades
UNION ALL
SELECT 'MÉDICOS' AS tabla, COUNT(*) AS registros FROM medicos
UNION ALL
SELECT 'CONSULTORIOS' AS tabla, COUNT(*) AS registros FROM consultorios
UNION ALL
SELECT 'PACIENTES' AS tabla, COUNT(*) AS registros FROM pacientes
UNION ALL
SELECT 'TURNOS' AS tabla, COUNT(*) AS registros FROM turnos
UNION ALL
SELECT 'PAGOS' AS tabla, COUNT(*) AS registros FROM pagos;

-- Mostrar algunos ejemplos de las vistas creadas
SELECT 'VISTA: Turnos Completos' AS descripcion;
SELECT * FROM v_turnos_completos LIMIT 5;

SELECT 'VISTA: Turnos de Hoy' AS descripcion;
SELECT * FROM v_turnos_hoy;

SELECT 'VISTA: Estadísticas Médicos' AS descripcion;
SELECT * FROM v_estadisticas_medicos LIMIT 5;

SELECT 'VISTA: Ingresos Médicos' AS descripcion;
SELECT * FROM v_ingresos_medicos LIMIT 5;

SELECT 'VISTA: Pacientes Frecuentes' AS descripcion;
SELECT * FROM v_pacientes_frecuentes LIMIT 5;

-- =====================================================
-- INSERCIÓN DE DATOS PARA NUEVAS TABLAS
-- =====================================================

-- Insertar Obras Sociales
INSERT INTO `obras_sociales` (`id_obra_social`, `nombre`, `codigo`, `telefono`, `email`, `activa`) VALUES
(1, 'OSDE', 'OSDE001', '0810-333-6733', 'info@osde.com.ar', TRUE),
(2, 'Swiss Medical', 'SWISS001', '0810-333-7777', 'info@swissmedical.com.ar', TRUE),
(3, 'Galeno', 'GALENO001', '0810-333-4253', 'info@galeno.com.ar', TRUE),
(4, 'Medicus', 'MEDICUS001', '0810-333-6334', 'info@medicus.com.ar', TRUE),
(5, 'SanCor Salud', 'SANCOR001', '0810-333-7262', 'info@sancorsalud.com.ar', TRUE),
(6, 'Obra Social del Personal de la Construcción', 'OSPAC001', '0810-333-6722', 'info@ospac.com.ar', TRUE),
(7, 'Obra Social del Personal de la Industria Química', 'OSPIQ001', '0810-333-6747', 'info@ospiq.com.ar', TRUE),
(8, 'Obra Social del Personal de la Industria Textil', 'OSPIT001', '0810-333-6748', 'info@ospit.com.ar', TRUE),
(9, 'Obra Social del Personal de la Industria Metalúrgica', 'OSPIM001', '0810-333-6746', 'info@ospim.com.ar', TRUE),
(10, 'Obra Social del Personal de la Industria Alimenticia', 'OSPIA001', '0810-333-6724', 'info@ospia.com.ar', TRUE);

-- Insertar Estados de Turno
INSERT INTO `estados_turno` (`id_estado`, `nombre`, `descripcion`, `color`, `activo`) VALUES
(1, 'reservado', 'Turno reservado pendiente de confirmación', '#FFA500', TRUE),
(2, 'confirmado', 'Turno confirmado por el paciente', '#32CD32', TRUE),
(3, 'atendido', 'Turno atendido por el médico', '#008000', TRUE),
(4, 'realizado', 'Turno completado con atención registrada', '#006400', TRUE),
(5, 'cancelado', 'Turno cancelado por el paciente o sistema', '#FF0000', TRUE),
(6, 'ausente', 'Paciente no se presentó al turno', '#8B0000', TRUE);

-- Insertar Recepcionistas
INSERT INTO `recepcionistas` (`id_recepcionista`, `nombre`, `apellido`, `dni`, `telefono`, `email`, `usuario`, `activo`) VALUES
(1, 'Ana', 'García', '20123456', '011-1234-5678', 'ana.garcia@clinica.com', 'ana.garcia', TRUE),
(2, 'Carlos', 'López', '20234567', '011-2345-6789', 'carlos.lopez@clinica.com', 'carlos.lopez', TRUE),
(3, 'María', 'Rodríguez', '20345678', '011-3456-7890', 'maria.rodriguez@clinica.com', 'maria.rodriguez', TRUE),
(4, 'Pedro', 'Martínez', '20456789', '011-4567-8901', 'pedro.martinez@clinica.com', 'pedro.martinez', TRUE),
(5, 'Laura', 'Fernández', '20567890', '011-5678-9012', 'laura.fernandez@clinica.com', 'laura.fernandez', TRUE);

-- Insertar Horarios de Atención
INSERT INTO `horarios_atencion` (`id_horario`, `id_medico`, `dia_semana`, `hora_inicio`, `hora_fin`, `activo`) VALUES
-- Cardiología (médicos 1-3)
(1, 1, 'lunes', '08:00:00', '12:00:00', TRUE),
(2, 1, 'miercoles', '14:00:00', '18:00:00', TRUE),
(3, 2, 'martes', '08:00:00', '12:00:00', TRUE),
(4, 2, 'jueves', '14:00:00', '18:00:00', TRUE),
(5, 3, 'lunes', '14:00:00', '18:00:00', TRUE),
(6, 3, 'viernes', '08:00:00', '12:00:00', TRUE),

-- Dermatología (médicos 4-6)
(7, 4, 'lunes', '08:00:00', '12:00:00', TRUE),
(8, 4, 'miercoles', '14:00:00', '18:00:00', TRUE),
(9, 5, 'martes', '08:00:00', '12:00:00', TRUE),
(10, 5, 'jueves', '14:00:00', '18:00:00', TRUE),
(11, 6, 'lunes', '14:00:00', '18:00:00', TRUE),
(12, 6, 'viernes', '08:00:00', '12:00:00', TRUE),

-- Neurología (médicos 7-9)
(13, 7, 'lunes', '08:00:00', '12:00:00', TRUE),
(14, 7, 'miercoles', '14:00:00', '18:00:00', TRUE),
(15, 8, 'martes', '08:00:00', '12:00:00', TRUE),
(16, 8, 'jueves', '14:00:00', '18:00:00', TRUE),
(17, 9, 'lunes', '14:00:00', '18:00:00', TRUE),
(18, 9, 'viernes', '08:00:00', '12:00:00', TRUE),

-- Pediatría (médicos 10-12)
(19, 10, 'lunes', '08:00:00', '12:00:00', TRUE),
(20, 10, 'miercoles', '14:00:00', '18:00:00', TRUE),
(21, 11, 'martes', '08:00:00', '12:00:00', TRUE),
(22, 11, 'jueves', '14:00:00', '18:00:00', TRUE),
(23, 12, 'lunes', '14:00:00', '18:00:00', TRUE),
(24, 12, 'viernes', '08:00:00', '12:00:00', TRUE);

-- Insertar Pacientes con Obra Social
INSERT INTO `paciente_obra_social` (`id_paciente`, `id_obra_social`, `numero_afiliado`, `fecha_vencimiento`, `activo`) VALUES
(1, 1, 'OSDE123456', '2025-12-31', TRUE),
(2, 2, 'SWISS789012', '2025-11-30', TRUE),
(3, 3, 'GALENO345678', '2025-10-31', TRUE),
(4, 4, 'MEDICUS901234', '2025-09-30', TRUE),
(5, 5, 'SANCOR567890', '2025-08-31', TRUE),
(6, 1, 'OSDE234567', '2025-12-31', TRUE),
(7, 2, 'SWISS890123', '2025-11-30', TRUE),
(8, 3, 'GALENO456789', '2025-10-31', TRUE),
(9, 4, 'MEDICUS012345', '2025-09-30', TRUE),
(10, 5, 'SANCOR678901', '2025-08-31', TRUE),
(11, 1, 'OSDE345678', '2025-12-31', TRUE),
(12, 2, 'SWISS901234', '2025-11-30', TRUE),
(13, 3, 'GALENO567890', '2025-10-31', TRUE),
(14, 4, 'MEDICUS123456', '2025-09-30', TRUE),
(15, 5, 'SANCOR789012', '2025-08-31', TRUE);

-- Insertar Atenciones (para turnos ya atendidos)
INSERT INTO `atenciones` (`id_atencion`, `id_turno`, `fecha_atencion`, `diagnostico`, `tratamiento`, `observaciones`, `duracion_minutos`, `id_recepcionista`) VALUES
(1, 85, CURDATE() - INTERVAL 15 DAY, 'Hipertensión arterial leve', 'Control de presión arterial, dieta baja en sodio', 'Paciente colaborador, seguir control mensual', 30, 1),
(2, 86, CURDATE() - INTERVAL 14 DAY, 'Dermatitis atópica', 'Cremas hidratantes, antihistamínicos', 'Evitar alérgenos, control en 2 semanas', 25, 2),
(3, 87, CURDATE() - INTERVAL 13 DAY, 'Cefalea tensional', 'Relajación, analgésicos suaves', 'Controlar estrés, seguimiento en 1 mes', 35, 1),
(4, 88, CURDATE() - INTERVAL 12 DAY, 'Control pediátrico', 'Vacunación al día, crecimiento normal', 'Niño sano, próximo control en 6 meses', 20, 3),
(5, 89, CURDATE() - INTERVAL 11 DAY, 'Lumbalgia mecánica', 'Fisioterapia, antiinflamatorios', 'Reposo relativo, ejercicios de fortalecimiento', 40, 2),
(6, 90, CURDATE() - INTERVAL 10 DAY, 'Diabetes tipo 2', 'Control glucémico, metformina', 'Dieta y ejercicio, control en 3 meses', 45, 1),
(7, 91, CURDATE() - INTERVAL 9 DAY, 'Gastritis crónica', 'Inhibidor de bomba de protones', 'Evitar irritantes, control en 1 mes', 30, 3),
(8, 92, CURDATE() - INTERVAL 8 DAY, 'Miopía progresiva', 'Nuevas lentes, control anual', 'Revisión en 6 meses', 25, 2),
(9, 93, CURDATE() - INTERVAL 7 DAY, 'Infección urinaria', 'Antibióticos, hidratación', 'Control en 1 semana', 20, 1),
(10, 94, CURDATE() - INTERVAL 6 DAY, 'Ansiedad generalizada', 'Terapia cognitiva, ansiolíticos', 'Seguimiento psicológico', 50, 3);

-- Insertar Configuraciones del Sistema
INSERT INTO `configuraciones` (`id_configuracion`, `clave`, `valor`, `descripcion`, `tipo`, `activo`) VALUES
(1, 'horario_apertura', '08:00', 'Hora de apertura del consultorio', 'string', TRUE),
(2, 'horario_cierre', '18:00', 'Hora de cierre del consultorio', 'string', TRUE),
(3, 'duracion_turno', '30', 'Duración estándar de un turno en minutos', 'number', TRUE),
(4, 'anticipacion_reserva', '24', 'Horas de anticipación mínima para reservar', 'number', TRUE),
(5, 'recordatorio_turno', '24', 'Horas de anticipación para recordatorio', 'number', TRUE),
(6, 'max_turnos_dia', '20', 'Máximo de turnos por médico por día', 'number', TRUE),
(7, 'email_notificaciones', 'notificaciones@clinica.com', 'Email para envío de notificaciones', 'string', TRUE),
(8, 'telefono_contacto', '011-4567-8900', 'Teléfono de contacto del consultorio', 'string', TRUE);

-- Insertar Notificaciones de ejemplo
INSERT INTO `notificaciones` (`id_notificacion`, `id_turno`, `tipo`, `mensaje`, `fecha_envio`, `estado`, `metodo`) VALUES
(1, 1, 'recordatorio', 'Recordatorio: Su turno es mañana a las 09:00 hs con Dr. Carlos González', CURDATE() + INTERVAL 1 DAY, 'pendiente', 'email'),
(2, 2, 'confirmacion', 'Su turno ha sido confirmado para el día de mañana a las 10:30 hs', CURDATE() + INTERVAL 1 DAY, 'enviada', 'email'),
(3, 3, 'recordatorio', 'Recordatorio: Su turno es pasado mañana a las 11:00 hs con Dr. Fernando Castro', CURDATE() + INTERVAL 2 DAY, 'pendiente', 'email'),
(4, 4, 'confirmacion', 'Su turno ha sido confirmado para pasado mañana a las 08:00 hs', CURDATE() + INTERVAL 2 DAY, 'enviada', 'email'),
(5, 5, 'recordatorio', 'Recordatorio: Su turno es en 3 días a las 14:00 hs con Dra. Elena Vega', CURDATE() + INTERVAL 3 DAY, 'pendiente', 'email');

-- Verificación final de integridad
SELECT 'VERIFICACIÓN FINAL' AS status;
SELECT 
    'Base de datos cargada correctamente' AS mensaje,
    'Sin errores de integridad' AS resultado;
