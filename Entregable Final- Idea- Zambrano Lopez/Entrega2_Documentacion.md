# SISTEMA DE GESTIÓN DE TURNOS MÉDICOS
## Entrega 2 - Documentación Técnica

---

## 📋 INFORMACIÓN DEL PROYECTO

**Nombre del Sistema:** Sistema de Gestión de Turnos Médicos  
**Base de Datos:** MySQL 8.0+  
**Motor:** InnoDB  
**Charset:** utf8mb4  
**Fecha de Entrega:** [Fecha actual]  

---

## 🗄️ ESTRUCTURA DE LA BASE DE DATOS

### Tablas Principales

1. **pacientes** - Información de los pacientes
2. **medicos** - Datos de los profesionales médicos
3. **especialidades** - Catálogo de especialidades médicas
4. **medico_especialidad** - Relación muchos a muchos entre médicos y especialidades
5. **consultorios** - Información de los consultorios disponibles
6. **turnos** - Registro de citas médicas
7. **pagos** - Información de pagos por turnos
8. **auditoria_turnos** - Registro de cambios en turnos

---

## 👁️ LISTADO DE VISTAS

### 1. v_turnos_completos
**Descripción:** Vista que proporciona información completa de todos los turnos, incluyendo datos del paciente, médico, especialidad, consultorio y pago asociado.

**Objetivo:** Centralizar toda la información relevante de un turno en una sola consulta, facilitando la gestión administrativa y la consulta de historiales.

**Tablas que la componen:**
- turnos (tabla principal)
- pacientes
- medicos
- consultorios
- medico_especialidad
- especialidades
- pagos (LEFT JOIN)

**Campos principales:**
- Información completa del paciente (nombre, DNI, teléfono)
- Datos del médico (nombre, matrícula)
- Especialidad médica
- Consultorio (número y piso)
- Fecha, hora y estado del turno
- Información de pago (monto, método)

### 2. v_turnos_hoy
**Descripción:** Vista filtrada que muestra únicamente los turnos programados para el día actual, ordenados por hora.

**Objetivo:** Facilitar la gestión diaria de turnos, permitiendo a la recepción y médicos ver rápidamente la agenda del día.

**Tablas que la componen:**
- turnos
- pacientes
- medicos
- consultorios
- medico_especialidad
- especialidades

**Filtros aplicados:**
- fecha = CURDATE()
- Ordenamiento por hora

### 3. v_estadisticas_medicos
**Descripción:** Vista que calcula estadísticas de rendimiento para cada médico, incluyendo total de turnos, turnos atendidos, cancelados y ausentes, con porcentaje de asistencia.

**Objetivo:** Proporcionar métricas de rendimiento para evaluación médica y gestión de recursos humanos.

**Tablas que la componen:**
- medicos
- turnos (LEFT JOIN)

**Métricas calculadas:**
- Total de turnos asignados
- Turnos efectivamente atendidos
- Turnos cancelados
- Turnos con ausencia del paciente
- Porcentaje de asistencia

### 4. v_ingresos_medicos
**Descripción:** Vista que calcula los ingresos generados por cada médico a través de los pagos de turnos.

**Objetivo:** Proporcionar información financiera para análisis de rentabilidad y comisiones médicas.

**Tablas que la componen:**
- medicos
- turnos
- pagos

**Métricas calculadas:**
- Total de ingresos por médico
- Cantidad de pagos procesados
- Promedio de pago por turno

### 5. v_pacientes_frecuentes
**Descripción:** Vista que identifica a los pacientes con mayor frecuencia de consultas, mostrando estadísticas de asistencia.

**Objetivo:** Identificar pacientes regulares para programas de fidelización y seguimiento médico especializado.

**Tablas que la componen:**
- pacientes
- turnos (LEFT JOIN)

**Métricas calculadas:**
- Total de turnos por paciente
- Fecha del último turno
- Cantidad de turnos atendidos

---

## ⚙️ LISTADO DE FUNCIONES

### 1. fn_calcular_edad
**Descripción:** Calcula la edad de una persona basándose en su fecha de nacimiento, considerando si ya cumplió años en el año actual.

**Objetivo:** Automatizar el cálculo de edad para validaciones médicas y reportes demográficos.

**Parámetros:**
- fecha_nacimiento (DATE): Fecha de nacimiento del paciente

**Retorna:** INT - Edad en años

**Uso:** SELECT fn_calcular_edad('1990-05-15') AS edad;

### 2. fn_validar_horario
**Descripción:** Valida si un horario de consulta está dentro del rango permitido de atención (8:00 a 18:00).

**Objetivo:** Asegurar que los turnos se programen únicamente en horarios de atención válidos.

**Parámetros:**
- hora_consulta (TIME): Hora propuesta para el turno

**Retorna:** BOOLEAN - TRUE si el horario es válido, FALSE en caso contrario

**Uso:** SELECT fn_validar_horario('14:30:00') AS horario_valido;

### 3. fn_consultorio_disponible
**Descripción:** Verifica si un consultorio está disponible en una fecha y hora específica.

**Objetivo:** Prevenir la doble asignación de consultorios y optimizar la gestión de recursos.

**Parámetros:**
- id_consultorio (INT): ID del consultorio a verificar
- fecha_consulta (DATE): Fecha propuesta
- hora_consulta (TIME): Hora propuesta

**Retorna:** BOOLEAN - TRUE si está disponible, FALSE si está ocupado

**Uso:** SELECT fn_consultorio_disponible(1, '2024-01-15', '10:00:00') AS disponible;

### 4. fn_calcular_monto_descuento
**Descripción:** Calcula el monto final aplicando un descuento porcentual al monto base.

**Objetivo:** Automatizar el cálculo de descuentos para promociones y convenios con obras sociales.

**Parámetros:**
- monto_base (DECIMAL): Monto original del turno
- porcentaje_descuento (DECIMAL): Porcentaje de descuento a aplicar

**Retorna:** DECIMAL - Monto final con descuento aplicado

**Uso:** SELECT fn_calcular_monto_descuento(200.00, 15.0) AS monto_final;

---

## 🔧 LISTADO DE STORED PROCEDURES

### 1. sp_reservar_turno
**Descripción:** Procedimiento que maneja la reserva completa de un turno, incluyendo validaciones de horario y disponibilidad.

**Objetivo:** Centralizar la lógica de reserva de turnos con validaciones automáticas y manejo de errores.

**Parámetros de entrada:**
- p_id_paciente (INT): ID del paciente
- p_id_medico (INT): ID del médico
- p_id_consultorio (INT): ID del consultorio
- p_fecha (DATE): Fecha del turno
- p_hora (TIME): Hora del turno

**Parámetros de salida:**
- p_resultado (VARCHAR): Mensaje de resultado de la operación

**Validaciones incluidas:**
- Verificación de horario válido
- Verificación de disponibilidad del consultorio
- Manejo de transacciones con rollback automático

### 2. sp_confirmar_turno
**Descripción:** Procedimiento para confirmar un turno previamente reservado, validando el estado actual.

**Objetivo:** Asegurar que solo los turnos en estado 'reservado' puedan ser confirmados.

**Parámetros de entrada:**
- p_id_turno (INT): ID del turno a confirmar

**Parámetros de salida:**
- p_resultado (VARCHAR): Mensaje de resultado de la operación

**Validaciones incluidas:**
- Verificación de existencia del turno
- Validación del estado actual
- Actualización atómica del estado

### 3. sp_reporte_ingresos
**Descripción:** Procedimiento que genera reportes de ingresos por médico en un rango de fechas específico.

**Objetivo:** Proporcionar información financiera detallada para análisis de rentabilidad y gestión administrativa.

**Parámetros de entrada:**
- p_fecha_desde (DATE): Fecha de inicio del reporte
- p_fecha_hasta (DATE): Fecha de fin del reporte
- p_id_medico (INT): ID del médico (opcional, NULL para todos)

**Datos que manipula:**
- medicos
- turnos
- pagos

**Métricas calculadas:**
- Total de turnos por médico
- Total de pagos procesados
- Ingresos totales
- Promedio de pago por turno

### 4. sp_cancelar_turnos_vencidos
**Descripción:** Procedimiento que cancela automáticamente todos los turnos reservados de días anteriores.

**Objetivo:** Mantener la base de datos limpia cancelando turnos que no fueron confirmados en tiempo.

**Parámetros:** Ninguno

**Lógica:**
- Identifica turnos con estado 'reservado' y fecha anterior a hoy
- Actualiza el estado a 'cancelado'
- Retorna el número de turnos cancelados

---

## 🎯 LISTADO DE TRIGGERS

### 1. tr_auditoria_turnos
**Descripción:** Trigger que registra automáticamente todos los cambios de estado en la tabla turnos.

**Evento que lo dispara:** AFTER UPDATE en tabla turnos

**Objetivo:** Mantener un historial completo de cambios para auditoría y seguimiento de turnos.

**Tabla que actúa:** turnos

**Datos registrados:**
- ID del turno modificado
- Estado anterior
- Estado nuevo
- Fecha y hora del cambio
- Usuario que realizó el cambio

**Tabla de auditoría:** auditoria_turnos

### 2. tr_validar_pago
**Descripción:** Trigger que valida las condiciones necesarias antes de insertar un nuevo pago.

**Evento que lo dispara:** BEFORE INSERT en tabla pagos

**Objetivo:** Asegurar la integridad de datos y que solo se registren pagos para turnos válidos.

**Tabla que actúa:** pagos

**Validaciones incluidas:**
- Verificación de que el turno esté en estado 'confirmado' o 'atendido'
- Establecimiento automático de fecha de pago si no se proporciona
- Prevención de pagos para turnos cancelados o ausentes

**Nota:** Este trigger garantiza la integridad de datos, por lo que los datos de prueba solo incluyen pagos para turnos válidos (confirmados/atendidos).

### 3. tr_actualizar_turno_pago
**Descripción:** Trigger que actualiza automáticamente el estado del turno cuando un pago es aprobado.

**Evento que lo dispara:** AFTER UPDATE en tabla pagos

**Objetivo:** Automatizar el flujo de trabajo marcando turnos como atendidos cuando se confirma el pago.

**Tabla que actúa:** pagos

**Lógica:**
- Detecta cuando un pago cambia a estado 'aprobado'
- Actualiza automáticamente el turno asociado a estado 'atendido'
- Solo actúa si el turno está en estado 'confirmado'

---

## 📊 PROCESO DE IMPORTACIÓN E INSERCIÓN DE DATOS

### Metodología de Carga de Datos

El proceso de carga de datos se realizó mediante scripts SQL estructurados que incluyen:

1. **Inserción de datos maestros:**
   - Especialidades médicas (12 registros)
   - Médicos (10 registros)
   - Relaciones médico-especialidad
   - Consultorios (12 registros)

2. **Inserción de datos de prueba:**
   - Pacientes (15 registros)
   - Turnos históricos y futuros (30+ registros)
   - Pagos asociados (17 registros)

### Archivos de Datos Utilizados

**Formato:** Scripts SQL (.sql)
- `script_creacion_objetos.sql` - Creación de estructura y objetos
- `script_insercion_datos.sql` - Inserción de datos de prueba

### Procedimiento de Carga

1. **Ejecución del script de creación:**
   ```sql
   SOURCE script_creacion_objetos.sql;
   ```

2. **Ejecución del script de inserción:**
   ```sql
   SOURCE script_insercion_datos.sql;
   ```

3. **Verificación de datos:**
   - Consultas de verificación incluidas en el script
   - Pruebas de funcionalidad de vistas, funciones y procedimientos

### Datos de Prueba Incluidos

- **Especialidades:** 30 especialidades médicas (Cardiología, Dermatología, Endocrinología, Gastroenterología, Ginecología, Neurología, Oftalmología, Ortopedia, Pediatría, Psiquiatría, Traumatología, Urología, Anestesiología, Cirugía General, Cirugía Plástica, Dermatología Pediátrica, Emergencias Médicas, Fisiatría, Geriatría, Hematología, Infectología, Medicina Interna, Nefrología, Neumología, Oncología, Patología, Radiología, Reumatología, Terapia Intensiva, Toxicología)
- **Médicos:** 42 profesionales con diferentes especialidades y matrículas únicas
- **Consultorios:** 36 consultorios distribuidos en 5 pisos
- **Pacientes:** 45 pacientes con datos completos (triplicado desde los 15 originales)
- **Turnos:** Más de 100 turnos con mezcla de históricos, actuales y futuros
- **Pagos:** 29 pagos con diferentes estados (aprobados, pendientes, rechazados) - Solo para turnos confirmados/atendidos

---

## ✅ VERIFICACIÓN DE FUNCIONALIDAD

### Pruebas Realizadas

1. **Vistas:**
   - ✅ v_turnos_completos - Información completa de turnos
   - ✅ v_turnos_hoy - Turnos del día actual
   - ✅ v_estadisticas_medicos - Métricas de rendimiento
   - ✅ v_ingresos_medicos - Análisis financiero
   - ✅ v_pacientes_frecuentes - Identificación de pacientes regulares

2. **Funciones:**
   - ✅ fn_calcular_edad - Cálculo de edad
   - ✅ fn_validar_horario - Validación de horarios
   - ✅ fn_consultorio_disponible - Verificación de disponibilidad
   - ✅ fn_calcular_monto_descuento - Cálculo de descuentos

3. **Stored Procedures:**
   - ✅ sp_reservar_turno - Reserva con validaciones
   - ✅ sp_confirmar_turno - Confirmación de turnos
   - ✅ sp_reporte_ingresos - Reportes financieros
   - ✅ sp_cancelar_turnos_vencidos - Limpieza automática

4. **Triggers:**
   - ✅ tr_auditoria_turnos - Registro de cambios
   - ✅ tr_validar_pago - Validación de pagos
   - ✅ tr_actualizar_turno_pago - Actualización automática

### Resultados de las Pruebas

Todos los objetos se ejecutan correctamente y proporcionan resultados coherentes con el diseño de la base de datos. Las vistas muestran información consolidada, las funciones realizan cálculos precisos, los procedimientos manejan transacciones correctamente y los triggers mantienen la integridad de los datos.

---

## 🚀 MEJORAS IMPLEMENTADAS

### Expansión de la Base de Datos

**Especialidades Médicas Ampliadas:**
- ✅ **30 especialidades** (anteriormente 12)
- ✅ Incluye especialidades avanzadas como Oncología, Cirugía Plástica, Terapia Intensiva
- ✅ Cobertura completa de todas las áreas médicas

**Plantel Médico Expandido:**
- ✅ **42 médicos** (anteriormente 10)
- ✅ **Matrículas únicas** para cada profesional
- ✅ **Información completa** con teléfonos y emails
- ✅ **Múltiples especialistas** por área médica

**Infraestructura de Consultorios:**
- ✅ **36 consultorios** distribuidos en 5 pisos
- ✅ **Organización por especialidad** y piso
- ✅ **Numeración sistemática** (101-506)

**Base de Pacientes Triplicada:**
- ✅ **45 pacientes** (anteriormente 15)
- ✅ **Datos demográficos completos** (DNI, fechas de nacimiento, direcciones)
- ✅ **Información de contacto** actualizada

**Datos de Prueba Robustos:**
- ✅ **Más de 100 turnos** programados
- ✅ **29 pagos** con diferentes estados (respetando validaciones de triggers)
- ✅ **Cobertura temporal** completa (históricos, actuales, futuros)
- ✅ **Estados variados** (reservado, confirmado, atendido, cancelado, ausente)

### Beneficios de las Mejoras

1. **Pruebas más realistas:** Los objetos (vistas, funciones, procedures, triggers) se prueban con datos más representativos
2. **Análisis estadístico mejorado:** Las vistas proporcionan información más rica con mayor volumen de datos
3. **Escalabilidad demostrada:** El sistema maneja eficientemente un volumen mayor de información
4. **Cobertura completa:** Todas las especialidades médicas están representadas
5. **Datos balanceados:** Distribución equitativa de turnos, pagos y estados

---

## 📁 ARCHIVOS ENTREGABLES

1. **script_creacion_objetos.sql** - Script completo de creación de objetos
2. **script_insercion_datos.sql** - Script de inserción de datos de prueba
3. **Entrega2_Documentacion.md** - Este documento de documentación

---

*Documentación generada para el Sistema de Gestión de Turnos Médicos - Entrega 2*
