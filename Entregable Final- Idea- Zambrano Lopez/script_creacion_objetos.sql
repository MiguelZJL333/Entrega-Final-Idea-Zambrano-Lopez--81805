-- =====================================================
-- SCRIPT DE CREACIÓN DE OBJETOS - SISTEMA TURNOS MÉDICOS
-- =====================================================

-- Crear base de datos si no existe
CREATE DATABASE IF NOT EXISTS `turnos_medicos_db` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `turnos_medicos_db`;

-- =====================================================
-- CREACIÓN DE TABLAS (Estructura existente)
-- =====================================================

CREATE TABLE IF NOT EXISTS `pacientes` (
  `id_paciente` INT AUTO_INCREMENT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `apellido` VARCHAR(100) NOT NULL,
  `dni` VARCHAR(20) NOT NULL,
  `fecha_nacimiento` DATE NOT NULL,
  `telefono` VARCHAR(30),
  `email` VARCHAR(150),
  `direccion` VARCHAR(200),
  PRIMARY KEY (`id_paciente`),
  CONSTRAINT `UNQ_pacientes_dni` UNIQUE (`dni`),
  INDEX `IDX_pacientes_dni` (`dni`),
  INDEX `IDX_pacientes_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `medicos` (
  `id_medico` INT AUTO_INCREMENT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `apellido` VARCHAR(100) NOT NULL,
  `matricula` VARCHAR(50) NOT NULL,
  `telefono` VARCHAR(30),
  `email` VARCHAR(150),
  PRIMARY KEY (`id_medico`),
  CONSTRAINT `UNQ_medicos_matricula` UNIQUE (`matricula`),
  INDEX `IDX_medicos_matricula` (`matricula`),
  INDEX `IDX_medicos_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `especialidades` (
  `id_especialidad` INT AUTO_INCREMENT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_especialidad`),
  CONSTRAINT `UNQ_especialidades_nombre` UNIQUE (`nombre`),
  INDEX `IDX_especialidades_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `medico_especialidad` (
  `id_medico` INT NOT NULL,
  `id_especialidad` INT NOT NULL,
  PRIMARY KEY (`id_medico`, `id_especialidad`),
  CONSTRAINT `FK_medico_especialidad_id_medico_medicos` FOREIGN KEY (`id_medico`) REFERENCES `medicos`(`id_medico`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_medico_especialidad_id_especialidad_especialidades` FOREIGN KEY (`id_especialidad`) REFERENCES `especialidades`(`id_especialidad`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `consultorios` (
  `id_consultorio` INT AUTO_INCREMENT NOT NULL,
  `numero` VARCHAR(20) NOT NULL,
  `piso` VARCHAR(10),
  `descripcion` VARCHAR(150),
  PRIMARY KEY (`id_consultorio`),
  INDEX `IDX_consultorios_numero` (`numero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `turnos` (
  `id_turno` INT AUTO_INCREMENT NOT NULL,
  `id_paciente` INT NOT NULL,
  `id_medico` INT NOT NULL,
  `id_consultorio` INT NOT NULL,
  `fecha` DATE NOT NULL,
  `hora` TIME NOT NULL,
  `estado` ENUM('reservado','confirmado','atendido','cancelado','ausente') NOT NULL,
  PRIMARY KEY (`id_turno`),
  INDEX `IDX_turnos_id_paciente` (`id_paciente`),
  INDEX `IDX_turnos_id_medico` (`id_medico`),
  INDEX `IDX_turnos_id_consultorio` (`id_consultorio`),
  INDEX `IDX_turnos_fecha` (`fecha`),
  INDEX `IDX_turnos_hora` (`hora`),
  INDEX `IDX_turnos_estado` (`estado`),
  CONSTRAINT `FK_turnos_id_paciente_pacientes` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes`(`id_paciente`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_turnos_id_medico_medicos` FOREIGN KEY (`id_medico`) REFERENCES `medicos`(`id_medico`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_turnos_id_consultorio_consultorios` FOREIGN KEY (`id_consultorio`) REFERENCES `consultorios`(`id_consultorio`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `pagos` (
  `id_pago` INT AUTO_INCREMENT NOT NULL,
  `id_turno` INT NOT NULL,
  `monto` DECIMAL(10,2) NOT NULL,
  `metodo` ENUM('efectivo','tarjeta','obra_social') NOT NULL,
  `fecha_pago` DATETIME NOT NULL,
  `estado` ENUM('pendiente','aprobado','rechazado') NOT NULL,
  PRIMARY KEY (`id_pago`),
  INDEX `IDX_pagos_id_turno` (`id_turno`),
  INDEX `IDX_pagos_metodo` (`metodo`),
  INDEX `IDX_pagos_fecha_pago` (`fecha_pago`),
  INDEX `IDX_pagos_estado` (`estado`),
  CONSTRAINT `FK_pagos_id_turno_turnos` FOREIGN KEY (`id_turno`) REFERENCES `turnos`(`id_turno`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- CREACIÓN DE VISTAS
-- =====================================================

-- Vista 1: Información completa de turnos
CREATE OR REPLACE VIEW `v_turnos_completos` AS
SELECT 
    t.id_turno,
    CONCAT(p.nombre, ' ', p.apellido) AS paciente_completo,
    p.dni AS paciente_dni,
    p.telefono AS paciente_telefono,
    CONCAT(m.nombre, ' ', m.apellido) AS medico_completo,
    m.matricula AS medico_matricula,
    e.nombre AS especialidad,
    CONCAT(c.numero, ' - Piso ', c.piso) AS consultorio_completo,
    t.fecha,
    t.hora,
    t.estado,
    CASE 
        WHEN pa.monto IS NOT NULL THEN pa.monto
        ELSE 0
    END AS monto_pago,
    CASE 
        WHEN pa.metodo IS NOT NULL THEN pa.metodo
        ELSE 'sin_pago'
    END AS metodo_pago
FROM turnos t
INNER JOIN pacientes p ON t.id_paciente = p.id_paciente
INNER JOIN medicos m ON t.id_medico = m.id_medico
INNER JOIN consultorios c ON t.id_consultorio = c.id_consultorio
INNER JOIN medico_especialidad me ON m.id_medico = me.id_medico
INNER JOIN especialidades e ON me.id_especialidad = e.id_especialidad
LEFT JOIN pagos pa ON t.id_turno = pa.id_turno;

-- Vista 2: Turnos del día actual
CREATE OR REPLACE VIEW `v_turnos_hoy` AS
SELECT 
    t.id_turno,
    CONCAT(p.nombre, ' ', p.apellido) AS paciente,
    CONCAT(m.nombre, ' ', m.apellido) AS medico,
    e.nombre AS especialidad,
    c.numero AS consultorio,
    t.hora,
    t.estado
FROM turnos t
INNER JOIN pacientes p ON t.id_paciente = p.id_paciente
INNER JOIN medicos m ON t.id_medico = m.id_medico
INNER JOIN consultorios c ON t.id_consultorio = c.id_consultorio
INNER JOIN medico_especialidad me ON m.id_medico = me.id_medico
INNER JOIN especialidades e ON me.id_especialidad = e.id_especialidad
WHERE t.fecha = CURDATE()
ORDER BY t.hora;

-- Vista 3: Estadísticas de médicos
CREATE OR REPLACE VIEW `v_estadisticas_medicos` AS
SELECT 
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico_completo,
    m.matricula,
    COUNT(t.id_turno) AS total_turnos,
    COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) AS turnos_atendidos,
    COUNT(CASE WHEN t.estado = 'cancelado' THEN 1 END) AS turnos_cancelados,
    COUNT(CASE WHEN t.estado = 'ausente' THEN 1 END) AS turnos_ausentes,
    ROUND((COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) / COUNT(t.id_turno)) * 100, 2) AS porcentaje_asistencia
FROM medicos m
LEFT JOIN turnos t ON m.id_medico = t.id_medico
GROUP BY m.id_medico, m.nombre, m.apellido, m.matricula;

-- Vista 4: Ingresos por médico
CREATE OR REPLACE VIEW `v_ingresos_medicos` AS
SELECT 
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico_completo,
    m.matricula,
    COALESCE(SUM(pa.monto), 0) AS total_ingresos,
    COUNT(pa.id_pago) AS total_pagos,
    AVG(pa.monto) AS promedio_pago
FROM medicos m
LEFT JOIN turnos t ON m.id_medico = t.id_medico
LEFT JOIN pagos pa ON t.id_turno = pa.id_turno AND pa.estado = 'aprobado'
GROUP BY m.id_medico, m.nombre, m.apellido, m.matricula;

-- Vista 5: Pacientes frecuentes
CREATE OR REPLACE VIEW `v_pacientes_frecuentes` AS
SELECT 
    p.id_paciente,
    CONCAT(p.nombre, ' ', p.apellido) AS paciente_completo,
    p.dni,
    p.telefono,
    COUNT(t.id_turno) AS total_turnos,
    MAX(t.fecha) AS ultimo_turno,
    COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) AS turnos_atendidos
FROM pacientes p
LEFT JOIN turnos t ON p.id_paciente = t.id_paciente
GROUP BY p.id_paciente, p.nombre, p.apellido, p.dni, p.telefono
HAVING COUNT(t.id_turno) > 0
ORDER BY total_turnos DESC;

-- =====================================================
-- VISTAS ADICIONALES REQUERIDAS
-- =====================================================

-- Vista 6: Turnos por Médico
CREATE OR REPLACE VIEW `v_turnos_por_medico` AS
SELECT 
    m.id_medico,
    CONCAT(m.nombre, ' ', m.apellido) AS medico_completo,
    m.matricula,
    e.nombre AS especialidad,
    COUNT(t.id_turno) AS total_turnos,
    COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) AS turnos_atendidos,
    COUNT(CASE WHEN t.estado = 'cancelado' THEN 1 END) AS turnos_cancelados,
    COUNT(CASE WHEN t.estado = 'ausente' THEN 1 END) AS turnos_ausentes,
    COUNT(CASE WHEN t.estado = 'reservado' THEN 1 END) AS turnos_reservados,
    COUNT(CASE WHEN t.estado = 'confirmado' THEN 1 END) AS turnos_confirmados,
    ROUND((COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) / COUNT(t.id_turno)) * 100, 2) AS porcentaje_asistencia
FROM medicos m
LEFT JOIN medico_especialidad me ON m.id_medico = me.id_medico
LEFT JOIN especialidades e ON me.id_especialidad = e.id_especialidad
LEFT JOIN turnos t ON m.id_medico = t.id_medico
GROUP BY m.id_medico, m.nombre, m.apellido, m.matricula, e.nombre
ORDER BY total_turnos DESC;

-- Vista 7: Pacientes por Obra Social
CREATE OR REPLACE VIEW `v_pacientes_por_obra_social` AS
SELECT 
    os.id_obra_social,
    os.nombre AS obra_social,
    os.codigo,
    COUNT(pos.id_paciente) AS total_pacientes,
    COUNT(t.id_turno) AS total_turnos,
    COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) AS turnos_atendidos,
    COALESCE(SUM(p.monto), 0) AS ingresos_totales,
    COALESCE(AVG(p.monto), 0) AS promedio_por_turno
FROM obras_sociales os
LEFT JOIN paciente_obra_social pos ON os.id_obra_social = pos.id_obra_social AND pos.activo = TRUE
LEFT JOIN turnos t ON pos.id_paciente = t.id_paciente
LEFT JOIN pagos p ON t.id_turno = p.id_turno AND p.estado = 'aprobado'
GROUP BY os.id_obra_social, os.nombre, os.codigo
ORDER BY total_pacientes DESC;

-- Vista 8: Especialidades Más Solicitadas
CREATE OR REPLACE VIEW `v_especialidades_mas_solicitadas` AS
SELECT 
    e.id_especialidad,
    e.nombre AS especialidad,
    COUNT(t.id_turno) AS total_turnos,
    COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) AS turnos_atendidos,
    COUNT(CASE WHEN t.estado = 'cancelado' THEN 1 END) AS turnos_cancelados,
    COUNT(CASE WHEN t.estado = 'ausente' THEN 1 END) AS turnos_ausentes,
    ROUND((COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) / COUNT(t.id_turno)) * 100, 2) AS porcentaje_asistencia,
    COALESCE(SUM(pa.monto), 0) AS ingresos_totales,
    COUNT(DISTINCT m.id_medico) AS medicos_disponibles
FROM especialidades e
LEFT JOIN medico_especialidad me ON e.id_especialidad = me.id_especialidad
LEFT JOIN medicos m ON me.id_medico = m.id_medico
LEFT JOIN turnos t ON m.id_medico = t.id_medico
LEFT JOIN pagos pa ON t.id_turno = pa.id_turno AND pa.estado = 'aprobado'
GROUP BY e.id_especialidad, e.nombre
ORDER BY total_turnos DESC;

-- Vista 9: Turnos por Estado
CREATE OR REPLACE VIEW `v_turnos_por_estado` AS
SELECT 
    t.estado,
    COUNT(*) AS cantidad_turnos,
    ROUND((COUNT(*) / (SELECT COUNT(*) FROM turnos)) * 100, 2) AS porcentaje,
    COUNT(CASE WHEN t.fecha >= CURDATE() THEN 1 END) AS turnos_futuros,
    COUNT(CASE WHEN t.fecha < CURDATE() THEN 1 END) AS turnos_historicos,
    COALESCE(SUM(pa.monto), 0) AS ingresos_totales,
    COALESCE(AVG(pa.monto), 0) AS promedio_por_turno
FROM turnos t
LEFT JOIN pagos pa ON t.id_turno = pa.id_turno AND pa.estado = 'aprobado'
GROUP BY t.estado
ORDER BY cantidad_turnos DESC;

-- Vista 10: Cancelaciones por Mes
CREATE OR REPLACE VIEW `v_cancelaciones_por_mes` AS
SELECT 
    YEAR(t.fecha) AS año,
    MONTH(t.fecha) AS mes,
    MONTHNAME(t.fecha) AS nombre_mes,
    COUNT(*) AS total_cancelaciones,
    COUNT(CASE WHEN t.estado = 'cancelado' THEN 1 END) AS cancelaciones_confirmadas,
    COUNT(CASE WHEN t.estado = 'ausente' THEN 1 END) AS ausencias,
    COUNT(DISTINCT t.id_medico) AS medicos_afectados,
    COUNT(DISTINCT t.id_paciente) AS pacientes_afectados,
    ROUND((COUNT(CASE WHEN t.estado = 'cancelado' THEN 1 END) / COUNT(*)) * 100, 2) AS porcentaje_cancelaciones
FROM turnos t
WHERE t.estado IN ('cancelado', 'ausente')
GROUP BY YEAR(t.fecha), MONTH(t.fecha), MONTHNAME(t.fecha)
ORDER BY año DESC, mes DESC;

-- =====================================================
-- CREACIÓN DE FUNCIONES
-- =====================================================

-- Función 1: Calcular edad del paciente
DELIMITER //
CREATE FUNCTION `fn_calcular_edad`(fecha_nacimiento DATE) 
RETURNS INT
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE edad INT;
    SET edad = YEAR(CURDATE()) - YEAR(fecha_nacimiento);
    IF DATE_FORMAT(CURDATE(), '%m%d') < DATE_FORMAT(fecha_nacimiento, '%m%d') THEN
        SET edad = edad - 1;
    END IF;
    RETURN edad;
END//
DELIMITER ;

-- Función 2: Validar horario de consulta
DELIMITER //
CREATE FUNCTION `fn_validar_horario`(hora_consulta TIME) 
RETURNS BOOLEAN
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE es_valido BOOLEAN DEFAULT FALSE;
    
    -- Horario de atención: 8:00 a 18:00
    IF hora_consulta >= '08:00:00' AND hora_consulta <= '18:00:00' THEN
        SET es_valido = TRUE;
    END IF;
    
    RETURN es_valido;
END//
DELIMITER ;

-- Función 3: Obtener disponibilidad de consultorio
DELIMITER //
CREATE FUNCTION `fn_consultorio_disponible`(id_consultorio INT, fecha_consulta DATE, hora_consulta TIME) 
RETURNS BOOLEAN
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE turnos_existentes INT DEFAULT 0;
    
    SELECT COUNT(*) INTO turnos_existentes
    FROM turnos 
    WHERE id_consultorio = id_consultorio 
    AND fecha = fecha_consulta 
    AND hora = hora_consulta
    AND estado IN ('reservado', 'confirmado');
    
    RETURN turnos_existentes = 0;
END//
DELIMITER ;

-- Función 4: Calcular monto con descuento
DELIMITER //
CREATE FUNCTION `fn_calcular_monto_descuento`(monto_base DECIMAL(10,2), porcentaje_descuento DECIMAL(5,2)) 
RETURNS DECIMAL(10,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE monto_final DECIMAL(10,2);
    SET monto_final = monto_base - (monto_base * porcentaje_descuento / 100);
    RETURN monto_final;
END//
DELIMITER ;

-- =====================================================
-- FUNCIONES ADICIONALES REQUERIDAS
-- =====================================================

-- Función 5: Calcular porcentaje de turnos cancelados por médico
DELIMITER //
CREATE FUNCTION `fn_porcentaje_cancelaciones_medico`(p_id_medico INT) 
RETURNS DECIMAL(5,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE total_turnos INT DEFAULT 0;
    DECLARE turnos_cancelados INT DEFAULT 0;
    DECLARE porcentaje DECIMAL(5,2) DEFAULT 0;
    
    -- Contar total de turnos del médico
    SELECT COUNT(*) INTO total_turnos
    FROM turnos 
    WHERE id_medico = p_id_medico;
    
    -- Contar turnos cancelados del médico
    SELECT COUNT(*) INTO turnos_cancelados
    FROM turnos 
    WHERE id_medico = p_id_medico 
    AND estado = 'cancelado';
    
    -- Calcular porcentaje
    IF total_turnos > 0 THEN
        SET porcentaje = (turnos_cancelados / total_turnos) * 100;
    END IF;
    
    RETURN porcentaje;
END//
DELIMITER ;

-- Función 6: Verificar disponibilidad horaria de un médico
DELIMITER //
CREATE FUNCTION `fn_disponibilidad_medico`(p_id_medico INT, p_fecha DATE, p_hora TIME) 
RETURNS BOOLEAN
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE dia_semana VARCHAR(20);
    DECLARE horario_valido BOOLEAN DEFAULT FALSE;
    DECLARE turno_existente INT DEFAULT 0;
    
    -- Obtener día de la semana
    SET dia_semana = DAYNAME(p_fecha);
    
    -- Verificar si el médico tiene horario en ese día
    SELECT COUNT(*) INTO horario_valido
    FROM horarios_atencion 
    WHERE id_medico = p_id_medico 
    AND dia_semana = dia_semana
    AND hora_inicio <= p_hora 
    AND hora_fin >= p_hora
    AND activo = TRUE;
    
    -- Si no tiene horario, no está disponible
    IF horario_valido = 0 THEN
        RETURN FALSE;
    END IF;
    
    -- Verificar si ya tiene un turno en ese horario
    SELECT COUNT(*) INTO turno_existente
    FROM turnos 
    WHERE id_medico = p_id_medico 
    AND fecha = p_fecha 
    AND hora = p_hora
    AND estado IN ('reservado', 'confirmado');
    
    -- Si ya tiene turno, no está disponible
    IF turno_existente > 0 THEN
        RETURN FALSE;
    END IF;
    
    RETURN TRUE;
END//
DELIMITER ;

-- =====================================================
-- CREACIÓN DE STORED PROCEDURES
-- =====================================================

-- Procedure 1: Reservar turno
DELIMITER //
CREATE PROCEDURE `sp_reservar_turno`(
    IN p_id_paciente INT,
    IN p_id_medico INT,
    IN p_id_consultorio INT,
    IN p_fecha DATE,
    IN p_hora TIME,
    OUT p_resultado VARCHAR(100)
)
BEGIN
    DECLARE v_disponible BOOLEAN DEFAULT FALSE;
    DECLARE v_horario_valido BOOLEAN DEFAULT FALSE;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_resultado = 'Error al reservar turno';
    END;
    
    START TRANSACTION;
    
    -- Validar horario
    SET v_horario_valido = fn_validar_horario(p_hora);
    IF NOT v_horario_valido THEN
        SET p_resultado = 'Horario no válido (8:00-18:00)';
        ROLLBACK;
    ELSE
        -- Verificar disponibilidad
        SET v_disponible = fn_consultorio_disponible(p_id_consultorio, p_fecha, p_hora);
        IF NOT v_disponible THEN
            SET p_resultado = 'Consultorio no disponible en ese horario';
            ROLLBACK;
        ELSE
            -- Insertar turno
            INSERT INTO turnos (id_paciente, id_medico, id_consultorio, fecha, hora, estado)
            VALUES (p_id_paciente, p_id_medico, p_id_consultorio, p_fecha, p_hora, 'reservado');
            
            SET p_resultado = 'Turno reservado exitosamente';
            COMMIT;
        END IF;
    END IF;
END//
DELIMITER ;

-- Procedure 2: Confirmar turno
DELIMITER //
CREATE PROCEDURE `sp_confirmar_turno`(
    IN p_id_turno INT,
    OUT p_resultado VARCHAR(100)
)
BEGIN
    DECLARE v_estado_actual VARCHAR(20);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_resultado = 'Error al confirmar turno';
    END;
    
    START TRANSACTION;
    
    -- Obtener estado actual
    SELECT estado INTO v_estado_actual FROM turnos WHERE id_turno = p_id_turno;
    
    IF v_estado_actual IS NULL THEN
        SET p_resultado = 'Turno no encontrado';
        ROLLBACK;
    ELSEIF v_estado_actual != 'reservado' THEN
        SET p_resultado = 'El turno no puede ser confirmado en su estado actual';
        ROLLBACK;
    ELSE
        UPDATE turnos SET estado = 'confirmado' WHERE id_turno = p_id_turno;
        SET p_resultado = 'Turno confirmado exitosamente';
        COMMIT;
    END IF;
END//
DELIMITER ;

-- Procedure 3: Generar reporte de ingresos
DELIMITER //
CREATE PROCEDURE `sp_reporte_ingresos`(
    IN p_fecha_desde DATE,
    IN p_fecha_hasta DATE,
    IN p_id_medico INT
)
BEGIN
    SELECT 
        m.id_medico,
        CONCAT(m.nombre, ' ', m.apellido) AS medico,
        m.matricula,
        COUNT(t.id_turno) AS total_turnos,
        COUNT(pa.id_pago) AS total_pagos,
        COALESCE(SUM(pa.monto), 0) AS ingresos_totales,
        COALESCE(AVG(pa.monto), 0) AS promedio_pago
    FROM medicos m
    LEFT JOIN turnos t ON m.id_medico = t.id_medico 
        AND t.fecha BETWEEN p_fecha_desde AND p_fecha_hasta
    LEFT JOIN pagos pa ON t.id_turno = pa.id_turno 
        AND pa.estado = 'aprobado'
    WHERE (p_id_medico IS NULL OR m.id_medico = p_id_medico)
    GROUP BY m.id_medico, m.nombre, m.apellido, m.matricula
    ORDER BY ingresos_totales DESC;
END//
DELIMITER ;

-- Procedure 4: Cancelar turnos vencidos
DELIMITER //
CREATE PROCEDURE `sp_cancelar_turnos_vencidos`()
BEGIN
    DECLARE v_turnos_cancelados INT DEFAULT 0;
    
    -- Cancelar turnos reservados de días anteriores
    UPDATE turnos 
    SET estado = 'cancelado' 
    WHERE estado = 'reservado' 
    AND fecha < CURDATE();
    
    SET v_turnos_cancelados = ROW_COUNT();
    
    SELECT CONCAT('Se cancelaron ', v_turnos_cancelados, ' turnos vencidos') AS resultado;
END//
DELIMITER ;

-- =====================================================
-- STORED PROCEDURES ADICIONALES REQUERIDOS
-- =====================================================

-- Procedure 5: Asignar automáticamente turno disponible
DELIMITER //
CREATE PROCEDURE `sp_asignar_turno_automatico`(
    IN p_id_paciente INT,
    IN p_id_especialidad INT,
    IN p_fecha_desde DATE,
    IN p_fecha_hasta DATE,
    OUT p_resultado VARCHAR(200)
)
BEGIN
    DECLARE v_id_medico INT DEFAULT 0;
    DECLARE v_id_consultorio INT DEFAULT 0;
    DECLARE v_fecha_disponible DATE;
    DECLARE v_hora_disponible TIME;
    DECLARE v_id_turno INT DEFAULT 0;
    DECLARE v_disponible BOOLEAN DEFAULT FALSE;
    DECLARE v_done INT DEFAULT FALSE;
    
    DECLARE cursor_medicos CURSOR FOR
        SELECT DISTINCT m.id_medico
        FROM medicos m
        INNER JOIN medico_especialidad me ON m.id_medico = me.id_medico
        WHERE me.id_especialidad = p_id_especialidad;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = TRUE;
    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_resultado = 'Error al asignar turno automático';
    END;
    
    START TRANSACTION;
    
    -- Buscar médico disponible
    OPEN cursor_medicos;
    medicos_loop: LOOP
        FETCH cursor_medicos INTO v_id_medico;
        IF v_done THEN
            LEAVE medicos_loop;
        END IF;
        
        -- Buscar consultorio disponible para la especialidad
        SELECT c.id_consultorio INTO v_id_consultorio
        FROM consultorios c
        WHERE c.id_consultorio IN (
            SELECT DISTINCT t.id_consultorio 
            FROM turnos t 
            INNER JOIN medico_especialidad me ON t.id_medico = me.id_medico
            WHERE me.id_especialidad = p_id_especialidad
        )
        LIMIT 1;
        
        -- Buscar fecha y hora disponible
        SET v_fecha_disponible = p_fecha_desde;
        WHILE v_fecha_disponible <= p_fecha_hasta DO
            SET v_hora_disponible = '08:00:00';
            WHILE v_hora_disponible <= '18:00:00' DO
                SET v_disponible = fn_disponibilidad_medico(v_id_medico, v_fecha_disponible, v_hora_disponible);
                IF v_disponible THEN
                    -- Insertar turno
                    INSERT INTO turnos (id_paciente, id_medico, id_consultorio, fecha, hora, estado)
                    VALUES (p_id_paciente, v_id_medico, v_id_consultorio, v_fecha_disponible, v_hora_disponible, 'reservado');
                    
                    SET v_id_turno = LAST_INSERT_ID();
                    SET p_resultado = CONCAT('Turno asignado automáticamente - ID: ', v_id_turno, ' - Fecha: ', v_fecha_disponible, ' - Hora: ', v_hora_disponible);
                    COMMIT;
                    CLOSE cursor_medicos;
                    LEAVE medicos_loop;
                END IF;
                SET v_hora_disponible = ADDTIME(v_hora_disponible, '00:30:00');
            END WHILE;
            SET v_fecha_disponible = DATE_ADD(v_fecha_disponible, INTERVAL 1 DAY);
        END WHILE;
    END LOOP;
    CLOSE cursor_medicos;
    
    IF v_id_turno = 0 THEN
        SET p_resultado = 'No se encontraron horarios disponibles para la especialidad solicitada';
        ROLLBACK;
    END IF;
END//
DELIMITER ;

-- Procedure 6: Generar reporte mensual de turnos por médico y estado
DELIMITER //
CREATE PROCEDURE `sp_reporte_mensual_turnos`(
    IN p_año INT,
    IN p_mes INT,
    IN p_id_medico INT
)
BEGIN
    SELECT 
        m.id_medico,
        CONCAT(m.nombre, ' ', m.apellido) AS medico_completo,
        m.matricula,
        e.nombre AS especialidad,
        t.estado,
        COUNT(t.id_turno) AS cantidad_turnos,
        COUNT(CASE WHEN t.fecha >= DATE_SUB(CURDATE(), INTERVAL 30 DAY) THEN 1 END) AS turnos_ultimos_30_dias,
        COALESCE(SUM(pa.monto), 0) AS ingresos_totales,
        COALESCE(AVG(pa.monto), 0) AS promedio_por_turno,
        MIN(t.fecha) AS primera_fecha,
        MAX(t.fecha) AS ultima_fecha
    FROM medicos m
    INNER JOIN medico_especialidad me ON m.id_medico = me.id_medico
    INNER JOIN especialidades e ON me.id_especialidad = e.id_especialidad
    LEFT JOIN turnos t ON m.id_medico = t.id_medico 
        AND YEAR(t.fecha) = p_año 
        AND MONTH(t.fecha) = p_mes
    LEFT JOIN pagos pa ON t.id_turno = pa.id_turno AND pa.estado = 'aprobado'
    WHERE (p_id_medico IS NULL OR m.id_medico = p_id_medico)
    GROUP BY m.id_medico, m.nombre, m.apellido, m.matricula, e.nombre, t.estado
    ORDER BY m.id_medico, t.estado;
    
    -- Resumen general del mes
    SELECT 
        'RESUMEN MENSUAL' AS tipo_reporte,
        p_año AS año,
        p_mes AS mes,
        COUNT(DISTINCT t.id_medico) AS medicos_activos,
        COUNT(t.id_turno) AS total_turnos,
        COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) AS turnos_atendidos,
        COUNT(CASE WHEN t.estado = 'cancelado' THEN 1 END) AS turnos_cancelados,
        COUNT(CASE WHEN t.estado = 'ausente' THEN 1 END) AS turnos_ausentes,
        ROUND((COUNT(CASE WHEN t.estado = 'atendido' THEN 1 END) / COUNT(t.id_turno)) * 100, 2) AS porcentaje_asistencia,
        COALESCE(SUM(pa.monto), 0) AS ingresos_totales
    FROM turnos t
    LEFT JOIN pagos pa ON t.id_turno = pa.id_turno AND pa.estado = 'aprobado'
    WHERE YEAR(t.fecha) = p_año 
    AND MONTH(t.fecha) = p_mes
    AND (p_id_medico IS NULL OR t.id_medico = p_id_medico);
END//
DELIMITER ;

-- =====================================================
-- CREACIÓN DE TRIGGERS
-- =====================================================

-- Trigger 1: Auditoría de cambios en turnos
DELIMITER //
CREATE TRIGGER `tr_auditoria_turnos` 
AFTER UPDATE ON `turnos`
FOR EACH ROW
BEGIN
    INSERT INTO auditoria_turnos (
        id_turno, 
        estado_anterior, 
        estado_nuevo, 
        fecha_cambio, 
        usuario
    ) VALUES (
        NEW.id_turno,
        OLD.estado,
        NEW.estado,
        NOW(),
        USER()
    );
END//
DELIMITER ;

-- Trigger 2: Validar pago antes de insertar
DELIMITER //
CREATE TRIGGER `tr_validar_pago` 
BEFORE INSERT ON `pagos`
FOR EACH ROW
BEGIN
    DECLARE v_estado_turno VARCHAR(20);
    
    -- Obtener estado del turno
    SELECT estado INTO v_estado_turno 
    FROM turnos 
    WHERE id_turno = NEW.id_turno;
    
    -- Solo permitir pagos para turnos confirmados o atendidos
    IF v_estado_turno NOT IN ('confirmado', 'atendido') THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'No se puede registrar pago para turnos no confirmados';
    END IF;
    
    -- Establecer fecha de pago si no se proporciona
    IF NEW.fecha_pago IS NULL THEN
        SET NEW.fecha_pago = NOW();
    END IF;
END//
DELIMITER ;

-- Trigger 3: Actualizar estado de turno al confirmar pago
DELIMITER //
CREATE TRIGGER `tr_actualizar_turno_pago` 
AFTER UPDATE ON `pagos`
FOR EACH ROW
BEGIN
    -- Si el pago se aprueba, marcar turno como atendido
    IF OLD.estado != 'aprobado' AND NEW.estado = 'aprobado' THEN
        UPDATE turnos 
        SET estado = 'atendido' 
        WHERE id_turno = NEW.id_turno 
        AND estado = 'confirmado';
    END IF;
END//
DELIMITER ;

-- =====================================================
-- TRIGGERS ADICIONALES REQUERIDOS
-- =====================================================

-- Trigger 4: Cambiar automáticamente estado a "Realizado" cuando se registra atención
DELIMITER //
CREATE TRIGGER `tr_cambiar_estado_realizado` 
AFTER INSERT ON `atenciones`
FOR EACH ROW
BEGIN
    -- Cambiar estado del turno a "realizado" cuando se registra una atención
    UPDATE turnos 
    SET estado = 'realizado' 
    WHERE id_turno = NEW.id_turno 
    AND estado = 'atendido';
    
    -- Registrar en auditoría
    INSERT INTO auditoria_turnos (
        id_turno, 
        estado_anterior, 
        estado_nuevo, 
        fecha_cambio, 
        usuario,
        motivo
    ) VALUES (
        NEW.id_turno,
        'atendido',
        'realizado',
        NOW(),
        USER(),
        'Atención registrada - Estado cambiado automáticamente'
    );
END//
DELIMITER ;

-- Trigger 5: Registrar auditoría cuando se cancela un turno
DELIMITER //
CREATE TRIGGER `tr_auditoria_cancelacion` 
AFTER UPDATE ON `turnos`
FOR EACH ROW
BEGIN
    -- Solo registrar si el estado cambió a cancelado
    IF OLD.estado != 'cancelado' AND NEW.estado = 'cancelado' THEN
        INSERT INTO auditoria_turnos (
            id_turno, 
            estado_anterior, 
            estado_nuevo, 
            fecha_cambio, 
            usuario,
            motivo
        ) VALUES (
            NEW.id_turno,
            OLD.estado,
            NEW.estado,
            NOW(),
            USER(),
            'Turno cancelado - Auditoría automática'
        );
        
        -- Crear notificación de cancelación
        INSERT INTO notificaciones (
            id_turno,
            tipo,
            mensaje,
            fecha_envio,
            estado,
            metodo
        ) VALUES (
            NEW.id_turno,
            'cancelacion',
            CONCAT('Su turno del ', NEW.fecha, ' a las ', NEW.hora, ' ha sido cancelado.'),
            NOW(),
            'pendiente',
            'email'
        );
    END IF;
END//
DELIMITER ;

-- =====================================================
-- CREACIÓN DE TABLAS AUXILIARES ADICIONALES
-- =====================================================

-- Tabla de Obras Sociales
CREATE TABLE IF NOT EXISTS `obras_sociales` (
  `id_obra_social` INT AUTO_INCREMENT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `codigo` VARCHAR(20) NOT NULL,
  `telefono` VARCHAR(30),
  `email` VARCHAR(150),
  `activa` BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (`id_obra_social`),
  CONSTRAINT `UNQ_obras_sociales_codigo` UNIQUE (`codigo`),
  INDEX `IDX_obras_sociales_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Estados de Turno
CREATE TABLE IF NOT EXISTS `estados_turno` (
  `id_estado` INT AUTO_INCREMENT NOT NULL,
  `nombre` VARCHAR(50) NOT NULL,
  `descripcion` VARCHAR(200),
  `color` VARCHAR(20),
  `activo` BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (`id_estado`),
  CONSTRAINT `UNQ_estados_turno_nombre` UNIQUE (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Horarios de Atención
CREATE TABLE IF NOT EXISTS `horarios_atencion` (
  `id_horario` INT AUTO_INCREMENT NOT NULL,
  `id_medico` INT NOT NULL,
  `dia_semana` ENUM('lunes','martes','miercoles','jueves','viernes','sabado','domingo') NOT NULL,
  `hora_inicio` TIME NOT NULL,
  `hora_fin` TIME NOT NULL,
  `activo` BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (`id_horario`),
  INDEX `IDX_horarios_atencion_id_medico` (`id_medico`),
  INDEX `IDX_horarios_atencion_dia` (`dia_semana`),
  CONSTRAINT `FK_horarios_atencion_id_medico_medicos` FOREIGN KEY (`id_medico`) REFERENCES `medicos`(`id_medico`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Recepcionistas
CREATE TABLE IF NOT EXISTS `recepcionistas` (
  `id_recepcionista` INT AUTO_INCREMENT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `apellido` VARCHAR(100) NOT NULL,
  `dni` VARCHAR(20) NOT NULL,
  `telefono` VARCHAR(30),
  `email` VARCHAR(150),
  `usuario` VARCHAR(50) NOT NULL,
  `activo` BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (`id_recepcionista`),
  CONSTRAINT `UNQ_recepcionistas_dni` UNIQUE (`dni`),
  CONSTRAINT `UNQ_recepcionistas_usuario` UNIQUE (`usuario`),
  INDEX `IDX_recepcionistas_usuario` (`usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Atenciones (Tabla de Hechos)
CREATE TABLE IF NOT EXISTS `atenciones` (
  `id_atencion` INT AUTO_INCREMENT NOT NULL,
  `id_turno` INT NOT NULL,
  `fecha_atencion` DATETIME NOT NULL,
  `diagnostico` TEXT,
  `tratamiento` TEXT,
  `observaciones` TEXT,
  `duracion_minutos` INT,
  `id_recepcionista` INT,
  PRIMARY KEY (`id_atencion`),
  INDEX `IDX_atenciones_id_turno` (`id_turno`),
  INDEX `IDX_atenciones_fecha` (`fecha_atencion`),
  INDEX `IDX_atenciones_id_recepcionista` (`id_recepcionista`),
  CONSTRAINT `FK_atenciones_id_turno_turnos` FOREIGN KEY (`id_turno`) REFERENCES `turnos`(`id_turno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_atenciones_id_recepcionista_recepcionistas` FOREIGN KEY (`id_recepcionista`) REFERENCES `recepcionistas`(`id_recepcionista`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Pacientes con Obra Social
CREATE TABLE IF NOT EXISTS `paciente_obra_social` (
  `id_paciente` INT NOT NULL,
  `id_obra_social` INT NOT NULL,
  `numero_afiliado` VARCHAR(50),
  `fecha_vencimiento` DATE,
  `activo` BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (`id_paciente`, `id_obra_social`),
  CONSTRAINT `FK_paciente_obra_social_id_paciente_pacientes` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes`(`id_paciente`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_paciente_obra_social_id_obra_social_obras_sociales` FOREIGN KEY (`id_obra_social`) REFERENCES `obras_sociales`(`id_obra_social`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Notificaciones
CREATE TABLE IF NOT EXISTS `notificaciones` (
  `id_notificacion` INT AUTO_INCREMENT NOT NULL,
  `id_turno` INT NOT NULL,
  `tipo` ENUM('recordatorio','confirmacion','cancelacion','reprogramacion') NOT NULL,
  `mensaje` TEXT NOT NULL,
  `fecha_envio` DATETIME,
  `estado` ENUM('pendiente','enviada','fallida') DEFAULT 'pendiente',
  `metodo` ENUM('email','sms','whatsapp') NOT NULL,
  PRIMARY KEY (`id_notificacion`),
  INDEX `IDX_notificaciones_id_turno` (`id_turno`),
  INDEX `IDX_notificaciones_fecha_envio` (`fecha_envio`),
  INDEX `IDX_notificaciones_estado` (`estado`),
  CONSTRAINT `FK_notificaciones_id_turno_turnos` FOREIGN KEY (`id_turno`) REFERENCES `turnos`(`id_turno`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Configuraciones
CREATE TABLE IF NOT EXISTS `configuraciones` (
  `id_configuracion` INT AUTO_INCREMENT NOT NULL,
  `clave` VARCHAR(100) NOT NULL,
  `valor` TEXT,
  `descripcion` VARCHAR(200),
  `tipo` ENUM('string','number','boolean','json') DEFAULT 'string',
  `activo` BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (`id_configuracion`),
  CONSTRAINT `UNQ_configuraciones_clave` UNIQUE (`clave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Logs del Sistema
CREATE TABLE IF NOT EXISTS `logs_sistema` (
  `id_log` INT AUTO_INCREMENT NOT NULL,
  `tabla_afectada` VARCHAR(50) NOT NULL,
  `operacion` ENUM('INSERT','UPDATE','DELETE') NOT NULL,
  `registro_id` INT,
  `datos_anteriores` JSON,
  `datos_nuevos` JSON,
  `usuario` VARCHAR(100),
  `fecha_operacion` DATETIME NOT NULL,
  `ip_address` VARCHAR(45),
  PRIMARY KEY (`id_log`),
  INDEX `IDX_logs_sistema_tabla` (`tabla_afectada`),
  INDEX `IDX_logs_sistema_fecha` (`fecha_operacion`),
  INDEX `IDX_logs_sistema_usuario` (`usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de Auditoría de Turnos (mejorada)
CREATE TABLE IF NOT EXISTS `auditoria_turnos` (
  `id_auditoria` INT AUTO_INCREMENT NOT NULL,
  `id_turno` INT NOT NULL,
  `estado_anterior` VARCHAR(20) NOT NULL,
  `estado_nuevo` VARCHAR(20) NOT NULL,
  `fecha_cambio` DATETIME NOT NULL,
  `usuario` VARCHAR(100) NOT NULL,
  `motivo` VARCHAR(200),
  `ip_address` VARCHAR(45),
  PRIMARY KEY (`id_auditoria`),
  INDEX `IDX_auditoria_turnos_id_turno` (`id_turno`),
  INDEX `IDX_auditoria_turnos_fecha_cambio` (`fecha_cambio`),
  INDEX `IDX_auditoria_turnos_usuario` (`usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
