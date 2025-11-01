# DIAGRAMA ENTIDAD-RELACIÓN
## Sistema de Gestión de TURNOS MÉDICOS

---

## 📊 REPRESENTACIÓN TEXTUAL DEL DIAGRAMA E-R

```
                    ┌─────────────────┐
                    │    PACIENTES    │
                    │─────────────────│
                    │ id_paciente (PK)│
                    │ nombre          │
                    │ apellido        │
                    │ dni (UK)        │
                    │ fecha_nacimiento│
                    │ telefono        │
                    │ email           │
                    │ direccion       │
                    └─────────┬───────┘
                              │
                              │ 1:N
                              │
                    ┌─────────▼───────┐
                    │     TURNOS      │
                    │─────────────────│
                    │ id_turno (PK)   │
                    │ id_paciente (FK)│
                    │ id_medico (FK)  │
                    │ id_consultorio  │
                    │       (FK)      │
                    │ fecha           │
                    │ hora            │
                    │ estado          │
                    └─────┬─────┬─────┘
                          │     │
                          │ 1:1 │ 1:N
                          │     │
                    ┌─────▼─┐ ┌─▼─────────────┐
                    │ PAGOS │ │   MEDICOS     │
                    │───────│ │───────────────│
                    │id_pago│ │id_medico (PK) │
                    │(PK)   │ │nombre         │
                    │id_    │ │apellido       │
                    │turno  │ │matricula (UK) │
                    │(FK)   │ │telefono       │
                    │monto  │ │email          │
                    │metodo │ └───────┬───────┘
                    │fecha_ │         │
                    │pago   │         │ M:N
                    │estado │         │
                    └───────┘         │
                                      │
                    ┌─────────────────▼───────┐
                    │  MEDICO_ESPECIALIDAD    │
                    │─────────────────────────│
                    │ id_medico (FK,PK)       │
                    │ id_especialidad (FK,PK) │
                    └─────────┬───────────────┘
                              │
                              │ N:1
                              │
                    ┌─────────▼───────┐
                    │  ESPECIALIDADES │
                    │─────────────────│
                    │id_especialidad  │
                    │(PK)             │
                    │nombre (UK)      │
                    └─────────────────┘

                    ┌─────────────────┐
                    │  CONSULTORIOS   │
                    │─────────────────│
                    │id_consultorio   │
                    │(PK)             │
                    │numero           │
                    │piso             │
                    │descripcion      │
                    └─────────┬───────┘
                              │
                              │ 1:N
                              │
                    ┌─────────▼───────┐
                    │     TURNOS      │
                    │   (relación     │
                    │    ya mostrada) │
                    └─────────────────┘

                    ┌─────────────────┐
                    │ AUDITORIA_TURNOS│
                    │─────────────────│
                    │id_auditoria (PK)│
                    │id_turno         │
                    │estado_anterior  │
                    │estado_nuevo     │
                    │fecha_cambio     │
                    │usuario          │
                    └─────────────────┘
                          │
                          │ (relación con TURNOS)
                          │
                    ┌─────▼─────┐
                    │  TURNOS   │
                    │ (relación │
                    │  ya       │
                    │ mostrada) │
                    └───────────┘
```

---

## 🔗 RELACIONES DETALLADAS

### 1. PACIENTES ↔ TURNOS (1:N)
- **Un paciente** puede tener **múltiples turnos**
- **Un turno** pertenece a **un solo paciente**
- **Clave foránea**: `turnos.id_paciente` → `pacientes.id_paciente`

### 2. MÉDICOS ↔ TURNOS (1:N)
- **Un médico** puede atender **múltiples turnos**
- **Un turno** es atendido por **un solo médico**
- **Clave foránea**: `turnos.id_medico` → `medicos.id_medico`

### 3. CONSULTORIOS ↔ TURNOS (1:N)
- **Un consultorio** puede albergar **múltiples turnos**
- **Un turno** se realiza en **un solo consultorio**
- **Clave foránea**: `turnos.id_consultorio` → `consultorios.id_consultorio`

### 4. TURNOS ↔ PAGOS (1:1)
- **Un turno** tiene **un solo pago**
- **Un pago** corresponde a **un solo turno**
- **Clave foránea**: `pagos.id_turno` → `turnos.id_turno`

### 5. MÉDICOS ↔ ESPECIALIDADES (M:N)
- **Un médico** puede tener **múltiples especialidades**
- **Una especialidad** puede ser ejercida por **múltiples médicos**
- **Tabla intermedia**: `medico_especialidad`
- **Claves foráneas**: 
  - `medico_especialidad.id_medico` → `medicos.id_medico`
  - `medico_especialidad.id_especialidad` → `especialidades.id_especialidad`

### 6. TURNOS ↔ AUDITORÍA_TURNOS (1:N)
- **Un turno** puede tener **múltiples registros de auditoría**
- **Un registro de auditoría** corresponde a **un solo turno**
- **Relación implícita**: `auditoria_turnos.id_turno` → `turnos.id_turno`

---

## 🏷️ TIPOS DE CLAVES

### Claves Primarias (PK)
- **pacientes.id_paciente**: AUTO_INCREMENT
- **medicos.id_medico**: AUTO_INCREMENT
- **especialidades.id_especialidad**: AUTO_INCREMENT
- **consultorios.id_consultorio**: AUTO_INCREMENT
- **turnos.id_turno**: AUTO_INCREMENT
- **pagos.id_pago**: AUTO_INCREMENT
- **auditoria_turnos.id_auditoria**: AUTO_INCREMENT

### Claves Únicas (UK)
- **pacientes.dni**: UNIQUE
- **medicos.matricula**: UNIQUE
- **especialidades.nombre**: UNIQUE

### Claves Compuestas (CK)
- **medico_especialidad**: (id_medico, id_especialidad)

### Claves Foráneas (FK)
- **turnos.id_paciente** → **pacientes.id_paciente**
- **turnos.id_medico** → **medicos.id_medico**
- **turnos.id_consultorio** → **consultorios.id_consultorio**
- **pagos.id_turno** → **turnos.id_turno**
- **medico_especialidad.id_medico** → **medicos.id_medico**
- **medico_especialidad.id_especialidad** → **especialidades.id_especialidad**

---

## 📊 CARDINALIDADES

| Entidad A | Relación | Entidad B | Cardinalidad |
|-----------|----------|-----------|--------------|
| PACIENTES | tiene | TURNOS | 1:N |
| MÉDICOS | atiende | TURNOS | 1:N |
| CONSULTORIOS | alberga | TURNOS | 1:N |
| TURNOS | genera | PAGOS | 1:1 |
| MÉDICOS | ejerce | ESPECIALIDADES | M:N |
| TURNOS | registra | AUDITORÍA | 1:N |

---

## 🎯 ATRIBUTOS PRINCIPALES

### Entidades Fuerte (Independientes)
1. **PACIENTES**: Información demográfica
2. **MÉDICOS**: Datos profesionales
3. **ESPECIALIDADES**: Catálogo médico
4. **CONSULTORIOS**: Infraestructura física

### Entidades Débiles (Dependientes)
1. **TURNOS**: Depende de pacientes, médicos y consultorios
2. **PAGOS**: Depende de turnos
3. **AUDITORÍA_TURNOS**: Depende de turnos
4. **MEDICO_ESPECIALIDAD**: Tabla de relación

---

## 🔍 RESTRICCIONES DE INTEGRIDAD

### Restricciones de Dominio
- **turnos.estado**: ENUM('reservado','confirmado','atendido','cancelado','ausente')
- **pagos.metodo**: ENUM('efectivo','tarjeta','obra_social')
- **pagos.estado**: ENUM('pendiente','aprobado','rechazado')

### Restricciones de Integridad Referencial
- **ON DELETE CASCADE**: Eliminación en cascada para relaciones principales
- **ON UPDATE CASCADE**: Actualización en cascada para claves foráneas
- **ON DELETE RESTRICT**: Restricción para consultorios (evitar eliminación accidental)

### Restricciones de Integridad de Entidad
- **NOT NULL**: Todos los campos obligatorios
- **UNIQUE**: Campos que no pueden repetirse
- **AUTO_INCREMENT**: Generación automática de IDs

---

## 📈 ÍNDICES PARA OPTIMIZACIÓN

### Índices de Búsqueda Frecuente
- **pacientes.dni**: Búsqueda por documento
- **medicos.matricula**: Búsqueda por matrícula
- **turnos.fecha**: Filtros por fecha
- **turnos.estado**: Filtros por estado
- **pagos.estado**: Filtros por estado de pago

### Índices Compuestos
- **turnos(fecha, hora)**: Optimización de consultas temporales
- **turnos(id_medico, fecha)**: Consultas por médico y fecha
- **pagos(id_turno, estado)**: Consultas de pagos por turno

---

## 🎨 DIAGRAMA CONCEPTUAL

```
                    PACIENTES
                         │
                         │ (1:N)
                         ▼
                    ┌─────────┐    (1:N)    ┌─────────┐
                    │ TURNOS  │◄────────────┤ MÉDICOS │
                    │         │              │         │
                    │         │              │         │
                    │         │    (M:N)     │         │
                    │         │◄────────────►│         │
                    └─────────┘              └─────────┘
                         │                         │
                         │ (1:N)                   │
                         ▼                         │
                    ┌─────────┐                   │
                    │CONSULTORIOS                  │
                    │         │                   │
                    │         │                   │
                    │         │                   │
                    └─────────┘                   │
                                                 │
                                                 │
                    ┌─────────┐              ┌─────────┐
                    │ESPECIALIDADES          │         │
                    │         │              │         │
                    │         │              │         │
                    │         │              │         │
                    └─────────┘              └─────────┘

                    TURNOS (1:1) PAGOS
                    TURNOS (1:N) AUDITORÍA
```

---

*Diagrama E-R del Sistema de Gestión de Turnos Médicos - Diseño normalizado y optimizado para consultas eficientes*
