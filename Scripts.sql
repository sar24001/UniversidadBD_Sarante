/*Crear una base de datos llamada universidadBD, la cual maneja dos modulos, el academico y seguridad
Modulo seguridad: cargo y usuario
Modulo academico: carrera y estudiante
*/
USE Master;
go

if exists(select * from sys.databases where name = 'UniversidadBD')
begin
	drop database UniversidadBD

end
go

CREATE DATABASE UniversidadBD
go

USE UniversidadBD
GO

--Schema: Es un contenedor logico que sirve para organizar objetos dentro de una base de datos.

CREATE schema Academico
GO

CREATE schema Seguridad
GO

-- Tabla correo
CREATE TABLE Academico.Carrera (
    id INT PRIMARY KEY IDENTITY(1,1),
    nombre NVARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    created_at DATETIME DEFAULT SYSDATETIME(),
    deleted_at DATETIME NULL,
    CONSTRAINT CK_Carrera_Precio CHECK (precio > 0) -- precio mayor que cero
);
GO

-- Tabla Estudiante
CREATE TABLE Academico.Estudiante (
    id INT PRIMARY KEY IDENTITY(1,1),
    cif VARCHAR(8) NOT NULL UNIQUE,
    nombres NVARCHAR(60) NOT NULL,
    apellidos NVARCHAR(60) NOT NULL, -- corregido nombre (antes apelllidos)
    fechaNac DATE NULL,
    email NVARCHAR(120) NULL,
    idCarrera INT NOT NULL,
    CONSTRAINT FK_Estudiante_Carrera FOREIGN KEY (idCarrera) REFERENCES Academico.Carrera(id),
    CONSTRAINT CK_Estudiante_Email CHECK (email LIKE '_%@_%._%') -- validación básica de email
);
GO

-- Tabla cargo
CREATE TABLE Seguridad.Cargo (
    id INT PRIMARY KEY IDENTITY(1,1),
    nombre NVARCHAR(60) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME NULL,
    deleted_at DATETIME NULL
);
GO

-- Tabla usuario
CREATE TABLE Seguridad.Usuario (
    id INT PRIMARY KEY IDENTITY(1,1),
    cif VARCHAR(16) NOT NULL UNIQUE,
    nombres NVARCHAR(60) NOT NULL,
    apellidos NVARCHAR(60) NOT NULL,
    fecha_nac DATE NULL,
    pw VARBINARY(64) NOT NULL,
    email NVARCHAR(120) NULL,
    idCargo INT NOT NULL,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME NULL,
    deleted_at DATETIME NULL,
    CONSTRAINT FK_Usuario_Cargo FOREIGN KEY (idCargo) REFERENCES Seguridad.Cargo(id),
    CONSTRAINT CK_Usuario_Email CHECK (email LIKE '_%@_%._%'), -- validación básica de email
    CONSTRAINT CK_Usuario_Password CHECK (DATALENGTH(pw) >= 8) -- longitud mínima de contraseña
);
GO