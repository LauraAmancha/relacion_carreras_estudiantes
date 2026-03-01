-- =============================================
-- Creación de tablas
-- =============================================
CREATE TABLE Carrera (
    CarreraId INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(100) NOT NULL
);

CREATE TABLE Estudiante (
    EstudianteId INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(100) NOT NULL,
    Edad INT NOT NULL,
    CarreraId INT NOT NULL,
    FOREIGN KEY (CarreraId) REFERENCES Carrera(CarreraId)
);

-- =============================================
-- Procedimientos Almacenados para Carrera
-- =============================================
DROP PROCEDURE IF EXISTS sp_InsertarCarrera;
GO
CREATE PROCEDURE sp_InsertarCarrera
    @Nombre NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF EXISTS (SELECT 1 FROM Carrera WHERE Nombre = @Nombre)
        BEGIN
            RAISERROR('La carrera ya existe.',16,1);
            RETURN;
        END
        INSERT INTO Carrera (Nombre)
        VALUES (@Nombre);
        PRINT 'Carrera insertada correctamente.';
    END TRY
    BEGIN CATCH
        PRINT 'Error al insertar carrera.';
        PRINT ERROR_MESSAGE();
    END CATCH
END
GO

DROP PROCEDURE IF EXISTS sp_ListarCarreras;
GO
CREATE PROCEDURE sp_ListarCarreras
AS
BEGIN
    SELECT * FROM Carrera;
END
GO

DROP PROCEDURE IF EXISTS sp_ObtenerCarreraPorId;
GO
CREATE PROCEDURE sp_ObtenerCarreraPorId
    @CarreraId INT
AS
BEGIN
    SELECT * FROM Carrera
    WHERE CarreraId = @CarreraId;
END
GO

DROP PROCEDURE IF EXISTS sp_ActualizarCarrera;
GO
CREATE PROCEDURE sp_ActualizarCarrera
    @CarreraId INT,
    @Nombre NVARCHAR(100)
AS
BEGIN
    UPDATE Carrera
    SET Nombre = @Nombre
    WHERE CarreraId = @CarreraId;
END
GO

DROP PROCEDURE IF EXISTS sp_EliminarCarrera;
GO
CREATE PROCEDURE sp_EliminarCarrera
    @CarreraId INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Carrera WHERE CarreraId = @CarreraId)
        BEGIN
            RAISERROR('La carrera no existe.',16,1);
            RETURN;
        END
        IF EXISTS (SELECT 1 FROM Estudiante WHERE CarreraId = @CarreraId)
        BEGIN
            RAISERROR('No se puede eliminar la carrera porque tiene estudiantes asociados.',16,1);
            RETURN;
        END
        DELETE FROM Carrera
        WHERE CarreraId = @CarreraId;
        PRINT 'Carrera eliminada correctamente.';
    END TRY
    BEGIN CATCH
        PRINT 'Error al eliminar carrera.';
        PRINT ERROR_MESSAGE();
    END CATCH
END
GO

-- =============================================
-- Procedimientos Almacenados para Estudiante
-- =============================================
DROP PROCEDURE IF EXISTS sp_InsertarEstudiante;
GO
CREATE PROCEDURE sp_InsertarEstudiante
    @Nombre NVARCHAR(100),
    @Edad INT,
    @CarreraId INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @Edad <= 0
        BEGIN
            RAISERROR('La edad debe ser mayor a 0.',16,1);
            RETURN;
        END
        IF NOT EXISTS (SELECT 1 FROM Carrera WHERE CarreraId = @CarreraId)
        BEGIN
            RAISERROR('La carrera no existe.',16,1);
            RETURN;
        END
        INSERT INTO Estudiante (Nombre, Edad, CarreraId)
        VALUES (@Nombre, @Edad, @CarreraId);
        PRINT 'Estudiante insertado correctamente.';
    END TRY
    BEGIN CATCH
        PRINT 'Error al insertar estudiante.';
        PRINT ERROR_MESSAGE();
    END CATCH
END
GO

DROP PROCEDURE IF EXISTS sp_ListarEstudiantes;
GO
CREATE PROCEDURE sp_ListarEstudiantes
AS
BEGIN
    SET NOCOUNT ON;
    SELECT 
        E.EstudianteId,
        E.Nombre,
        E.Edad,
        C.Nombre AS Carrera
    FROM Estudiante E
    INNER JOIN Carrera C 
        ON E.CarreraId = C.CarreraId
    ORDER BY E.EstudianteId;
END
GO

DROP PROCEDURE IF EXISTS sp_ObtenerEstudiantePorId;
GO
CREATE PROCEDURE sp_ObtenerEstudiantePorId
    @EstudianteId INT
AS
BEGIN
    SELECT 
        E.EstudianteId,
        E.Nombre,
        E.Edad,
        C.Nombre AS Carrera
    FROM Estudiante E
    INNER JOIN Carrera C 
        ON E.CarreraId = C.CarreraId
    WHERE E.EstudianteId = @EstudianteId;
END
GO

DROP PROCEDURE IF EXISTS sp_ActualizarEstudiante;
GO
CREATE PROCEDURE sp_ActualizarEstudiante
    @EstudianteId INT,
    @Nombre NVARCHAR(100),
    @Edad INT,
    @CarreraId INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Estudiante WHERE EstudianteId = @EstudianteId)
        BEGIN
            RAISERROR('El estudiante no existe.',16,1);
            RETURN;
        END
        IF @Edad <= 0
        BEGIN
            RAISERROR('La edad debe ser mayor a 0.',16,1);
            RETURN;
        END
        IF NOT EXISTS (SELECT 1 FROM Carrera WHERE CarreraId = @CarreraId)
        BEGIN
            RAISERROR('La carrera no existe.',16,1);
            RETURN;
        END
        UPDATE Estudiante
        SET 
            Nombre = @Nombre,
            Edad = @Edad,
            CarreraId = @CarreraId
        WHERE EstudianteId = @EstudianteId;
        PRINT 'Estudiante actualizado correctamente.';
    END TRY
    BEGIN CATCH
        PRINT 'Error al actualizar estudiante.';
        PRINT ERROR_MESSAGE();
    END CATCH
END
GO

DROP PROCEDURE IF EXISTS sp_EliminarEstudiante;
GO
CREATE PROCEDURE sp_EliminarEstudiante
    @EstudianteId INT
AS
BEGIN
    DELETE FROM Estudiante
    WHERE EstudianteId = @EstudianteId;
END
GO