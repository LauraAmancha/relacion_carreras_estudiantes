# 🎓 Proyecto UniversidadDB - CRUD Profesional

![SQL Server](https://img.shields.io/badge/SQL%20Server-Database-red)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![CRUD](https://img.shields.io/badge/CRUD-Full-blue)
![Academic Project](https://img.shields.io/badge/Project-Academic-orange)

## 📌 Descripción

Este proyecto implementa un **CRUD completo** (Create, Read, Update, Delete) entre dos tablas relacionadas en SQL Server:

- 📚 **Carrera**  
- 👨‍🎓 **Estudiante**  

La relación se establece mediante la **clave foránea `CarreraId`** en la tabla `Estudiante`.  
El desarrollo incluye procedimientos almacenados profesionales con validaciones y manejo de errores.

---

## 🗂 Estructura de la Base de Datos

### 🔹 Tabla Carrera
| Campo | Tipo | Descripción |
|-------|------|------------|
| CarreraId | INT (PK, Identity) | Identificador único |
| Nombre | NVARCHAR(100) | Nombre de la carrera |

### 🔹 Tabla Estudiante
| Campo | Tipo | Descripción |
|-------|------|------------|
| EstudianteId | INT (PK, Identity) | Identificador único |
| Nombre | NVARCHAR(100) | Nombre del estudiante |
| Edad | INT | Edad del estudiante |
| CarreraId | INT (FK) | Relación con Carrera |

---

## ⚙ Procedimientos Almacenados

### 📌 CRUD Carrera
- sp_InsertarCarrera  
- sp_ListarCarreras  
- sp_ObtenerCarreraPorId  
- sp_ActualizarCarrera  
- sp_EliminarCarrera  

### 📌 CRUD Estudiante
- sp_InsertarEstudiante  
- sp_ListarEstudiantes (con JOIN)  
- sp_ObtenerEstudiantePorId  
- sp_ActualizarEstudiante  
- sp_EliminarEstudiante  

---

## 🛡 Buenas Prácticas

- Validaciones con IF EXISTS  
- Manejo de errores con TRY…CATCH  
- Uso de RAISERROR  
- Control de integridad referencial  
- SET NOCOUNT ON  

---

## 👩‍💻 Autor

**Laura Amancha**  
Proyecto académico – Bases de Datos 2026
