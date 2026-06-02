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