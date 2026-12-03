--crear base de datos y usarla

create DATABASE vicente;
use vicente;

--crear tablas para la base de datos 

CREATE TABLE Usuario(
IdUsuario tinyint PRIMARY KEY AUTO_INCREMENT ,
Nombre varchar (60) not null
);

CREATE table Tareas(
IdTarea tinyint PRIMARY KEY AUTO_INCREMENT ,
Tarea varchar (60) not null
);

CREATE table ListaCompra(
producto varchar (80) not null primary KEY,
cantidad tinyint not null 
);

create table reparto(
IdTarea tinyint,
IdUsuario tinyint,
Fecha date,
CONSTRAINT FK_TAR_ID
FOREIGN KEY (IdTarea) REFERENCES Tareas (IdTarea),
CONSTRAINT FK_usu_ID
FOREIGN KEY (IdUsuario) REFERENCES Usuario (IdUsuario),
PRIMARY KEY (Fecha, IdUsuario),
UNIQUE (Fecha, IdTarea);
);

--Insertar nombres en la tabla usuario y comprobar que vaya el auto-increment del ID usuario
INSERT INTO Usuario (Nombre) VALUES 
('Vicente'),
('Laura'),
('Mario'),
('Diego'),
('Miguel');

--Insertar tareas en la tabla tareas y comprobar que funcione el auto-increment del ID tarea
INSERT INTO Tareas (Tarea) VALUES 
('Sacar la basura'),
('Limpiar el baño'),
('Barrer y fregar el suelo'),
('Limpiar el salon'),
('Limpiar la cocina');

--Asignar tareas en la tabla reparto
INSERT INTO reparto (IdTarea, IdUsuario, Fecha) VALUES 
(1, 1, '2026-11-16'), 
(2, 2, '2026-11-16'), 
(3, 3, '2026-11-16'), 
(1, 2, '2026-11-17'), 
(2, 2, '2026-11-20'),
(3, 1, '2026-11-17'), 
(2, 3, '2026-11-18'), 
(2, 2, '2026-11-25'), 
(3, 2, '2026-11-18');

-- Provocar fallo 
/*INSERT INTO reparto (IdTarea, IdUsuario, Fecha) VALUES 
(3, 1, '2026-11-19');*/