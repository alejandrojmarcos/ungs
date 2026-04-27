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



--ejercicio 2a.  Los nombres de todos los bares.

SELECT bar FROM sirve s
	GROUP BY bar;

--ejercicio 2b. Los nombres de todes les bebedores.

SELECT bebedore FROM frecuenta
	GROUP BY bebedore;

--ejercicio 2c. Las cervezas que le gustan a Barney y que son servidas en el bar Rockeria.


SELECT cerveza 
FROM sirve
WHERE bar = 'Rockeria'
  AND cerveza IN (
      SELECT cerveza 
      FROM gusta
      WHERE bebedore = 'Barney'
  );

-- ejercicio 2d. Los bares que sirven todas las cervezas que le gustan a Misato Katsuragi.
--create table gusta (
--	bebedore text,
--	cerveza text
--);

--create table frecuenta (
--	bebedore text,
--	bar     text
--);

--create table sirve (
--	bar     text,
--	cerveza text
--);

SELECT DISTINCT bar
FROM sirve s1
WHERE NOT EXISTS (
    SELECT cerveza
    FROM gusta g
    WHERE bebedore = 'Misato Katsuragi'
      AND NOT EXISTS (
          SELECT cerveza
          FROM sirve s2
          WHERE s2.bar = s1.bar
            AND s2.cerveza = g.cerveza
      )
);