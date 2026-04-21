/*
Schema
======

 gusta(bebedore, cerveza)
 frecuenta(bebedore, bar)
 sirve(bar, cerveza)

Suponer que:

- Todas las cervezas son servidas en al menos un bar.
- Todes les bebedores frecuentan al menos un bar.
- Todos los bares sirven al menos una cerveza.
*/

drop database if exists birra;
create database birra;

\c birra

create table gusta (
	bebedore text,
	cerveza text
);

create table frecuenta (
	bebedore text,
	bar     text
);

create table sirve (
	bar     text,
	cerveza text
);

alter table sirve     add constraint sirve_pk     primary key (bar, cerveza);
alter table frecuenta add constraint frecuenta_pk primary key (bebedore, bar);
alter table gusta     add constraint gusta_pk     primary key (bebedore, cerveza);

insert into gusta values
	('Gauss',  'Alemana'),
	('Gauss',  'Negra'),
	('Newton', 'Quilmes'),
	('Misato Katsuragi',   'Quilmes'),
	('Misato Katsuragi',   'Alemana'),
	('Misato Katsuragi',   'Artesanal'),
	('Misato Katsuragi',   'Bud'),
	('Ritsuko Akagi',  'Bud'),
	('Ritsuko Akagi',  'Negra'),
	('Ritsuko Akagi',  'Artesanal');

insert into frecuenta values
	('Gauss',  'Rockeria'),
	('Newton', 'El Borracho Loco'),
	('Misato Katsuragi',   'Pool'),
	('Ritsuko Akagi',  'Pool'),
	('Misato Katsuragi',   'Rockeria'),
	('Ritsuko Akagi',  'El Borracho Loco');

insert into sirve values
	('Rockeria', 'Alemana'),
	('Rockeria', 'Artesanal'),
	('Rockeria', 'Bud'),
	('Rockeria', 'Quilmes'),
	('El Borracho Loco', 'Negra'),
	('El Borracho Loco', 'Bud'),
	('El Borracho Loco', 'Artesanal'),
	('Pool', 'Alemana'),
	('Pool', 'Negra'),
	('14', 'Alemana');
