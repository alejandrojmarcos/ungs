drop database if exists marina;
create database marina;

\c marina

create table bote(
	bid    int,
	color  varchar(64),
	nombre varchar(64)
);

create table marine(
	mid           int,
	nombre        varchar(64),
	puntaje       int,
	f_inscripción date
);

create table alquiler(
	bid   integer,
	mid   integer,
	fecha date
);

create table reserva(
	bid   integer,
	mid   integer,
	fecha date
);

alter table marine   add constraint marine_pk    primary key (mid);
alter table bote     add constraint bote_pk      primary key (bid);
alter table reserva  add constraint reserva_pk   primary key (bid, mid, fecha);
alter table alquiler add constraint alquiler_pk primary key (bid, mid, fecha);

alter table alquiler add constraint alquiler_mid_fk foreign key (mid) references marine(mid);
alter table alquiler add constraint alquiler_bid_fk foreign key (bid) references bote(bid);

alter table reserva add constraint reserva_mid_fk foreign key (mid) references marine(mid);
alter table reserva add constraint reserva_bid_fk foreign key (bid) references bote(bid);

insert into marine values(1, 'Lucifer', 100, '1999-01-01');
insert into marine values(2, 'Satan', 99, '2000-01-01');
insert into marine values(3, 'Belzebu', 98, '2001-01-01');
insert into marine values(4, 'Samael', 97, '2002-01-01');
insert into marine values(5, 'Azrael', 70, '2020-03-02');

insert into bote values(1, 'blue', 'Macross');
insert into bote values(2, 'red', 'SDF-1');
insert into bote values(3, 'yellow', 'Megadrive');
insert into bote values(4, 'black', 'Perla Negra');
insert into bote values(5, 'black', 'Arcadia');

insert into reserva values(1, 2, '2013-02-01');
insert into reserva values(2, 3, '2013-03-02');
insert into reserva values(2, 3, '2011-06-26');
insert into reserva values(3, 4, '2013-05-04');
insert into reserva values(3, 1, '2013-02-06');
insert into reserva values(2, 4, '2013-07-01');
insert into reserva values(1, 2, '2011-06-26');

insert into alquiler values(1, 2, '2011-02-01');
insert into alquiler values(2, 2, '2011-02-01');
insert into alquiler values(3, 2, '2011-02-01');
insert into alquiler values(4, 2, '2011-02-01');
insert into alquiler values(5, 2, '2011-02-01');
insert into alquiler values(2, 3, '2011-03-02');
insert into alquiler values(3, 4, '2012-05-04');
insert into alquiler values(3, 1, '2012-02-06');
insert into alquiler values(2, 4, '2013-07-01');
insert into alquiler values(1, 4, '2013-07-01');
insert into alquiler values(3, 4, '2011-06-26');
insert into alquiler values(5, 4, '2011-06-26');
insert into alquiler values(2, 1, '2011-06-26');
insert into alquiler values(4, 4, '2011-06-26');



-- ejercicio 1a. Obtener los nombres de los botes rojos.

select * from bote;
select nombre from bote where  color='red';

-- ejercicio 1b. Obtener los nombres de los marines que se inscribieron despues del 2011-06-26

select * from marine;
select nombre from marine where f_inscripcion > '2011-06-26';

-- ejercicio 1c. Obtener los nombres de les marines que se inscribieron durante el a\u00f1o 2012.

select nombre from marine where   '2012-01-01' < f_inscripcion and f_inscripcion < '2012-12-31';

-- ejercicio 1d. Obtener los bid\u2019s de los botes alquilados por le marine n\u00famero 3.

select * from alquiler;
select bid from alquiler where mid=3;


--ejercicio 1e. Obtener los nombres de les marines que alquilaron el bote "Macross".

select m.nombre from marine m, alquiler a, bote b
where  m.mid = a.mid
and a.bid = b.bid
and b.nombre = 'Macross';


-- ejercicio 1f. Obtener los nombres de los marines que alquilaron botes rojos.

--select * from marine m, alquiler a, bote b;

select m.nombre from marine m, alquiler a, bote b
where m.mid = a.mid
and a.bid = b.bid
and b.color = 'red';


--ejercicio 1g. Obtener los botes reservados para el 2011-06-26.

select * from bote b,  reserva r
where  b.bid = r.bid
and r.fecha = '2011-06-26';


--ejercicio 1h. Obtener los botes disponibles para alquilar el 2011-06-26.



SELECT * FROM bote

WHERE bid NOT IN

(SELECT bid FROM alquiler where fecha = '2011-06-23'
UNION
SELECT bid FROM reserva where fecha = '2011-06-23');


--ejercicio 1i. Obtener los nombres de les marines que no alquilaron ning\u00fan bote.

SELECT nombre FROM marine

WHERE mid NOT IN

(SELECT mid FROM alquiler
UNION 
SELECT mid FROM reserva);


-- ejercicio 1j. Obtener los nombres de les marines que alquilaron al menos dos botes.

SELECT * FROM alquiler;

SELECT  nombre from marine m
WHERE m.mid IN (
SELECT a.mid FROM alquiler a
GROUP BY a.mid
HAVING COUNT(*)>=2) ;


SELECT m.mid, m.nombre, COUNT(*)
FROM marine m, alquiler a
WHERE m.mid = a.mid
GROUP BY m.mid, m.nombre
HAVING COUNT(*) >= 2;


-- jercicio 1k. Obtener los nombres de les marines que alquilaron s\u00f3lo un bote.


SELECT m.nombre FROM marine m
WHERE m.mid IN (
SELECT a.mid FROM alquiler a
GROUP BY a.mid
HAVING COUNT(*)=1);


-- ejercicio 1l. Obtener los nombres de les marines que alquilaron todos los botes.


SELECT m.nombre FROM marine m
WHERE NOT  EXISTS (
    SELECT b.bid FROM bote b
	WHERE NOT EXISTS (
		SELECT a.bid FROM alquiler a
			WHERE b.bid = a.bid and  m.mid = a.mid));



-- ejercicio 1m. Obtener los nombres de les marines que alquilaron todos los botes verdes.


SELECT m.nombre FROM marine m
	WHERE NOT EXISTS (
		SELECT b.bid FROM bote b
			WHERE b.color = 'green'
				AND NOT EXISTS (
					SELECT a.bid FROM alquiler a
						WHERE b.bid = a.bid and m.mid = a.mid));


-- ejercicio 1n. Obtener las fechas en que hay botes reservados.


SELECT DISTINCT fecha FROM reserva;


-- ejercicio 1o. Obtener las fechas en que están reservados todos los botes.


SELECT fecha
FROM reserva
GROUP BY fecha
HAVING COUNT(DISTINCT bid) = (SELECT COUNT(*) FROM bote);

