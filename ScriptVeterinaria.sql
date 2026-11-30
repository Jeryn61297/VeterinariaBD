	create database if not exists veterinaria;
	
	use veterinaria;
	
	create table propietario(
	id_propietario int auto_increment primary key,
	nombre varchar(40) not null,
	apellido_pat varchar(40) not null,
	apellido_mat varchar(40) not null,
	telefono varchar(10) not null unique,
	correo varchar(60) not null unique,
	check (CHAR_LENGTH(telefono) = 10)
	);
	
	create table mascota(
	id_mascota int auto_increment primary key,
	nombre varchar(50) not null,
	especie varchar(50) not null,
	raza varchar(50) not null,
	edad int not null,
	id_propietario int not null,
	constraint fk_mascota_propietario
	foreign key (id_propietario)
	references propietario(id_propietario),
	check (edad >= 0)
	);
	
	create table consulta(
	id_consulta int auto_increment primary key,
	fecha datetime not null default current_timestamp,
	motivo varchar(100) not null,
	costo decimal(12,2) not null,
	id_mascota int not null,
	constraint fk_consulta_mascota
	foreign  key (id_mascota)
	references mascota(id_mascota),
	check (costo >= 0)
	);
	
	show tables;
	select * from propietario;
	select * from mascota;
	select * from consulta;
	
	insert into propietario values
	(1, 'Karyn', 'Bravo', 'Antunez', '7671198461', 'jeska_@yahoo.com'),
	(2, 'Kayli', 'Hernandez', 'Garcia', '7331234502', 'maria.hernandez@gmail.com'),
    (3, 'Fernanda', 'Martinez', 'Perez', '7331234503', 'fer.martinez@gmail.com'),
    (4, 'Ana', 'Gonzalez', 'Sanchez', '7331234504', 'ana.gonzalez@gmail.com'),
    (5, 'Luis', 'Torres', 'Mendoza', '7331234505', 'luis.torres@gmail.com'),
    (6, 'Fernanda', 'Castillo', 'Diaz', '7331234506', 'fernanda.castillo@gmail.com'),
    (7, 'Roberto', 'Morales', 'Cruz', '7331234507', 'roberto.morales@gmail.com'),
    (8, 'Daniela', 'Flores', 'Reyes', '7331234508', 'daniela.flores@gmail.com'),
    (9, 'Miguel', 'Ortiz', 'Ramirez', '7331234509', 'miguel.ortiz@gmail.com'),
    (10, 'Sofia', 'Vargas', 'Jimenez', '7331234510', 'sofia.vargas@gmail.com');
	
	insert into mascota values
	(1, 'Loba', 'Perro', 'Pastor Aleman', 12, 1),
    (2, 'Muñe', 'Perro', 'Pitbull', 9, 1),
    (3, 'Timmy', 'Perro', 'Chihuahua', 5, 1),
    (4, 'Michi', 'Gato', 'Siames', 4, 1),
    (5, 'Toby', 'Perro', 'Chihuahua', 1, 2),
    (6, 'Nala', 'Gato', 'Bengali', 2, 2),
    (7, 'Bruno', 'Perro', 'Pastor Aleman', 6, 3),
    (8, 'Pelusa', 'Conejo', 'Mini Lop', 1, 4),
    (9, 'Coco', 'Perro', 'Poodle', 3, 5),
    (10, 'Kira', 'Gato', 'Angora', 4, 5),
    (11, 'Simba', 'Gato', 'Maine Coon', 2, 6),
    (12, 'Zeus', 'Perro', 'Rottweiler', 5, 6),
    (13, 'Manchas', 'Perro', 'Dalmata', 3, 7),
    (14, 'Piolin', 'Ave', 'Canario', 1, 8),
    (15, 'Thor', 'Perro', 'Husky', 4, 9),
    (16, 'Miel', 'Gato', 'Criollo', 2, 10);
    
    update mascota set id_propietario = '10' where id_mascota = 16;
   
	insert into consulta values
	(1, '2026-01-05 09:30:00', 'Revision general', 550.00, 1),
    (2, '2026-02-10 10:00:00', 'Desparasitacion', 350.00, 1),
    (3, '2026-03-15 11:30:00', 'Vacunacion antirrabica', 480.00, 1),
    (4, '2026-01-08 12:00:00', 'Vacunacion Parvo', 450.00, 1),
    (5, '2026-03-20 09:00:00', 'Vacunacion refuerzo parvo', 420.00, 1),
    (6, '2026-01-05 09:30:00', 'Revision general', 450.00, 2),
    (7, '2026-02-10 10:00:00', 'Desparasitacion', 380.00, 2),
    (8, '2026-03-15 11:30:00', 'Vacunacion antirrabica', 500.00, 2),
    (9, '2026-01-08 12:00:00', 'Vacunacion Parvo', 600.00, 2),
    (10, '2026-03-20 09:00:00', 'Vacunacion refuerzo parvo', 320.00, 2),
    (11, '2026-01-05 09:30:00', 'Revision general', 400.00, 3),
    (12, '2026-02-10 10:00:00', 'Desparasitacion', 350.00, 3),
    (13, '2026-03-15 11:30:00', 'Vacunacion antirrabica', 450.00, 3),
    (14, '2026-01-08 12:00:00', 'Vacunacion Parvo', 380.00, 3),
    (15, '2026-03-20 09:00:00', 'Vacunacion refuerzo parvo', 320.00, 3),
    (16, '2026-01-05 09:30:00', 'Revision general', 360.00, 4),
    (17, '2026-02-10 10:00:00', 'Desparasitacion', 310.00, 4),
    (18, '2026-03-15 11:30:00', 'Vacunacion antirrabica', 300.00, 4),
    (19, '2026-01-08 12:00:00', 'Vacunacion Parvo', 340.00, 4),
    (20, '2026-03-20 09:00:00', 'Vacunacion refuerzo parvo', 300.00, 4),
	(21, '2026-09-29 10:30:00', 'Limpieza de oidos', 280.00, 5),
    (22, '2026-09-29 11:00:00', 'Desparasitacion', 180.00, 5),
    (23, '2026-10-05 15:00:00', 'Revision general', 350.00, 6),
    (24, '2026-10-05 15:30:00', 'Corte de pelo', 300.00, 6),
    (25, '2026-10-09 16:20:00', 'Desparasitacion', 180.00, 6),
    (26, '2026-10-12 09:00:00', 'Revision general', 350.00, 7),
    (27, '2026-10-12 10:30:00', 'Vacunacion parvo', 400.00, 7),
    (28, '2026-10-15 12:00:00', 'Corte de uñas', 150.00, 7),
    (29, '2026-10-11 09:00:00', 'Revision general', 250.00, 8),
    (30, '2026-10-15 10:30:00', 'Limpieza dental', 550.00, 8),
    (31, '2026-10-15 11:00:00', 'Desparasitacion', 180.00, 8),
	(32, '2026-10-05 09:00:00', 'Revision general', 250.00, 9),
    (33, '2026-10-15 10:30:00', 'Limpieza dental', 550.00, 9),
    (34, '2026-10-02 11:00:00', 'Corte de pelo', 300.00, 9),
    (35, '2026-10-08 09:30:00', 'Limpieza de oidos', 280.00, 10),
    (36, '2026-11-20 11:00:00', 'Desparasitacion', 180.00, 10),
    (37, '2026-11-10 10:00:00', 'Tratamiento para pulgas', 350.00, 10),
    (38, '2026-10-12 09:00:00', 'Revision general', 250.00, 11),
    (39, '2026-10-25 10:30:00', 'Vacunacion parvo', 400.00, 11),
    (40, '2026-11-15 12:00:00', 'Corte de uñas', 150.00, 11),
    (41, '2026-06-18 09:30:00', 'Curacion de herida', 450.00, 12),
    (42, '2026-06-20 10:00:00', 'Limpieza de heridas', 320.00, 12),
    (43, '2026-07-01 11:00:00', 'Desparasitacion', 180.00, 12),
    (44, '2026-06-22 09:00:00', 'Revision general', 250.00, 13),
    (45, '2026-07-05 10:30:00', 'Baño medicado', 400.00, 13),
    (46, '2026-07-25 11:00:00', 'Tratamiento antiparasitario externo', 380.00, 13),
    (47, '2026-06-28 09:30:00', 'Revision general', 200.00, 14),
    (48, '2026-07-12 10:00:00', 'Recorte de pico', 180.00, 14),
    (49, '2026-08-30 11:30:00', 'Revision de plumaje', 220.00, 14),
    (50, '2026-07-03 09:00:00', 'Vacunacion parvo', 400.00, 15),
    (51, '2026-07-18 10:30:00', 'Desparasitacion', 180.00, 15),
    (52, '2026-08-05 12:00:00', 'Fisioterapia veterinaria', 600.00, 15),
    (53, '2026-07-08 09:30:00', 'Revision general', 250.00, 16),
    (54, '2026-07-22 11:00:00', 'Limpieza dental', 500.00, 16),
    (55, '2026-08-10 10:00:00', 'Extraccion de cuerpo extraño', 750.00, 16);

	update consulta set id_mascota = '4' where id_consulta = 20;
	
	-- CONSULTA 1
	-- LISTA DE MASCOTAS Y SU PROPIETARIO Y TELEFONO
	select
	m.id_mascota,
	m.nombre as mascota,
	-- p.nombre as propietario,
	concat(p.nombre, ' ', p.apellido_pat) as propietario,
	p.telefono
	from mascota m
	inner join propietario p
	 on m.id_propietario = p.id_propietario;
	
	-- CONSULTA 2 
	-- CONSULTAS MAYORES DE $300 
	select
    c.id_consulta,
    m.nombre as mascota,
    c.fecha,
    c.motivo,
    c.costo
from consulta c
inner join mascota m
    on c.id_mascota = m.id_mascota
where c.costo > 300
order by c.costo desc;
	
	-- CONSULTA 3
-- RESUMEN DE CADA MASCOTA
select
    m.id_mascota,
    m.nombre as mascota,
    m.especie,
    COUNT(c.id_consulta) as total_visitas,
    COALESCE(SUM(c.costo), 0.00) as gasto_acumulado
from mascota m
left join consulta c
    on m.id_mascota = c.id_mascota
group by
    m.id_mascota,
    m.nombre,
    m.especie
order by gasto_acumulado desc;
	
	-- contar registros por tabla
	select
    (select COUNT(*) from propietario) as total_propietarios,
    (select COUNT(*) from mascota) as total_mascotas,
    (select COUNT(*) from consulta) as total_consultas;
	
	-- CONSULTAR MASCOTAS POR PROPIETARIO
	select
    p.id_propietario,
    concat(p.nombre, ' ', p.apellido_pat) as propietario,
    count(m.id_mascota) as total_mascotas
from propietario p
left join mascota m
    on p.id_propietario = m.id_propietario
group by
    p.id_propietario,
    p.nombre,
    p.apellido_pat
order by total_mascotas desc;


-- Historial completo de la veterinaria
	select
    c.id_consulta,
    c.fecha,
    CONCAT(p.nombre, ' ', p.apellido_pat) as propietario,
    m.nombre as mascota,
    m.especie,
    c.motivo,
    c.costo
from consulta c
inner join mascota m
    on c.id_mascota = m.id_mascota
inner join propietario p
    on m.id_propietario = p.id_propietario
order by c.fecha asc ;
	
