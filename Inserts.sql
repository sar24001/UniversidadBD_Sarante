USE UniversidadBD
GO

SELECT * FROM Academico.Carrera;
GO

insert into Academico.Carrera(nombre, precio) values(N'Ingieneria de Sistemas',1500)

update Academico.Carrera set precio = 2000.99, update_at= GETDATE() where id=1

-- Pruebas de Inserciones
-- Insertar carreras válidas
INSERT INTO Academico.Carrera (nombre, precio) VALUES ('Medicina', 2000.00);
INSERT INTO Academico.Carrera (nombre, precio) VALUES ('Derecho', 1200.00);

-- Insertar estudiantes válidos
INSERT INTO Academico.Estudiante (cif, nombres, apellidos, fechaNac, email, idCarrera)
VALUES ('A1234567', 'María', 'Sarante', '2000-05-10', 'maria@gmail.com', 1);

-- Insertar cargos válidos
INSERT INTO Seguridad.Cargo (nombre) VALUES ('Administrador');
INSERT INTO Seguridad.Cargo (nombre) VALUES ('Profesor');

-- Insertar usuarios válidos
INSERT INTO Seguridad.Usuario (cif, nombres, apellidos, fecha_nac, pw, email, idCargo)
VALUES ('U123456789', 'Luis', 'Salinas', '1995-03-15', CONVERT(VARBINARY(64), 'password123'), 'luis@ejemplo.com', 1);