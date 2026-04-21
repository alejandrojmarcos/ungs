-- Para stored procedures y triggers
drop database if exists bedelia;
create database bedelia;

\c bedelia

create table alumne (legajo int, nombre text, apellido text);
create table materia (cod int, nombre text);
create table cursa (legajo int, cod_materia int, semestre text);

alter table alumne add constraint alumne_pk primary key (legajo);
alter table materia add constraint materia_pk primary key (cod);
alter table cursa add constraint cursa_pk primary key (legajo, cod_materia, semestre);

alter table cursa add constraint cursa_legajo_fk foreign key (legajo) references alumne (legajo);
alter table cursa add constraint cursa_código_fk foreign key (cod_materia) references materia (cod);

insert into alumne values (1, 'Cristina', 'Kirchner');
insert into alumne values (2, 'Nestor', 'Kirchner');
insert into alumne values (3, 'Juan Domingo', 'Perón');
insert into alumne values (4, 'María Eva', 'Duarte');
insert into alumne values (10, 'Diego Armando', 'Maradona');
insert into alumne values (5, 'Juan Carlos', 'Olave');
insert into alumne values (6, 'Juan Román', 'Riquelme');

insert into materia values (629, 'Programación I');
insert into materia values (221, 'Orga I');
insert into materia values (625, 'Sistemas Operativos');
insert into materia values (626, 'Bases de Datos I');
insert into materia values (624, 'Bases de Datos II');
insert into materia values (627, 'Historía del Peronísmo');

insert into cursa values (1, 629, '2022-01');
insert into cursa values (1, 221, '2022-01');
insert into cursa values (1, 625, '2022-02');
insert into cursa values (1, 626, '2022-02');
insert into cursa values (1, 627, '2022-02');

insert into cursa values (2, 627, '2022-01');
insert into cursa values (2, 629, '2022-01');
insert into cursa values (2, 221, '2022-01');
insert into cursa values (2, 625, '2022-02');
insert into cursa values (2, 626, '2022-02');
insert into cursa values (2, 624, '2023-01');

insert into cursa values (3, 627, '1945-01');
insert into cursa values (4, 627, '1945-01');
insert into cursa values (6, 627, '2021-01');

insert into cursa values (5, 627, '2021-02');
insert into cursa values (5, 629, '2022-01');
insert into cursa values (5, 221, '2022-02');

insert into cursa values (10, 627, '2022-01');
insert into cursa values (10, 629, '2022-02');
insert into cursa values (10, 221, '2022-02');
