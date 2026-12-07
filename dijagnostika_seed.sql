DROP SCHEMA IF EXISTS dijagnostika CASCADE;
CREATE SCHEMA dijagnostika;
SET search_path TO dijagnostika;


CREATE TABLE lokal (lokal_id INT PRIMARY KEY, naziv TEXT NOT NULL, grad TEXT NOT NULL, datum_otvaranja DATE NOT NULL);
CREATE TABLE artikal (artikal_id INT PRIMARY KEY, naziv TEXT NOT NULL, kategorija TEXT NOT NULL, cena_sa_pdv NUMERIC(10,2) NOT NULL, stopa_pdv NUMERIC(4,2) NOT NULL);
CREATE TABLE racun (racun_id INT PRIMARY KEY, lokal_id INT REFERENCES lokal, datum_vreme TIMESTAMP NOT NULL, nacin_placanja TEXT NOT NULL);
CREATE TABLE stavka_racuna (stavka_id INT PRIMARY KEY, racun_id INT REFERENCES racun, artikal_id INT REFERENCES artikal, kolicina INT NOT NULL);


INSERT INTO lokal VALUES
(1,'Lokal 1 - Centar','Beograd','2021-03-01'),
(2,'Lokal 2 - Vracar','Beograd','2022-06-15'),
(3,'Lokal 3 - Novi Sad','Novi Sad','2024-02-01');

INSERT INTO artikal VALUES
(1,'Espresso','Kafa',180,0.2),
(2,'Kapucino','Kafa',240,0.2),
(3,'Domaca limunada','Pice',290,0.2),
(4,'Kisela voda 0.33','Pice',190,0.2),
(5,'Pljeskavica','Hrana',690,0.1),
(6,'Cezar salata','Hrana',820,0.1),
(7,'Palacinka nutela','Desert',390,0.1),
(8,'Pivo 0.5','Alkohol',350,0.2);

INSERT INTO racun VALUES
(1,1,'2026-11-05 14:41','kartica'),
(2,2,'2026-11-30 16:13','kartica'),
(3,1,'2026-11-03 16:27','kartica'),
(4,2,'2026-11-02 17:37','kartica'),
(5,2,'2026-11-05 12:26','kartica'),
(6,2,'2026-11-06 09:37','gotovina'),
(7,1,'2026-11-02 17:13','kartica'),
(8,2,'2026-11-08 09:36','kartica'),
(9,1,'2026-11-25 13:09','kartica'),
(10,1,'2026-11-16 17:51','kartica'),
(11,2,'2026-11-22 09:03','gotovina'),
(12,1,'2026-11-15 13:10','gotovina'),
(13,1,'2026-11-10 10:47','kartica'),
(14,1,'2026-11-05 21:27','gotovina'),
(15,1,'2026-11-05 11:42','kartica'),
(16,1,'2026-11-10 08:09','kartica'),
(17,2,'2026-11-02 15:57','gotovina'),
(18,2,'2026-11-13 14:25','kartica'),
(19,1,'2026-11-07 09:13','kartica'),
(20,1,'2026-11-19 10:34','kartica'),
(21,2,'2026-11-12 17:23','kartica'),
(22,3,'2026-11-15 15:30','kartica'),
(23,2,'2026-11-24 12:30','gotovina'),
(24,1,'2026-11-18 08:48','gotovina'),
(25,1,'2026-11-08 16:34','gotovina'),
(26,2,'2026-11-07 16:31','kartica'),
(27,2,'2026-11-07 19:38','kartica'),
(28,1,'2026-11-16 17:57','gotovina'),
(29,1,'2026-11-21 09:53','gotovina'),
(30,2,'2026-11-16 10:27','gotovina');

INSERT INTO stavka_racuna VALUES
(1,1,2,2),
(2,2,7,2),
(3,3,4,3),
(4,4,4,1),
(5,5,5,3),
(6,6,6,3),
(7,6,1,3),
(8,7,6,2),
(9,7,4,2),
(10,7,5,1),
(11,7,7,1),
(12,8,6,3),
(13,8,8,1),
(14,8,4,1),
(15,8,3,3),
(16,9,1,3),
(17,9,6,2),
(18,9,8,2),
(19,9,5,3),
(20,10,2,2),
(21,11,8,2),
(22,11,3,3),
(23,11,6,2),
(24,12,8,1),
(25,13,7,1),
(26,13,8,2),
(27,13,4,2),
(28,13,1,3),
(29,14,7,2),
(30,14,3,1),
(31,14,6,1),
(32,15,8,3),
(33,16,6,3),
(34,16,2,3),
(35,16,8,3),
(36,18,8,3),
(37,19,2,3),
(38,19,3,1),
(39,20,1,3),
(40,20,8,2),
(41,20,2,1),
(42,21,2,2),
(43,22,3,1),
(44,23,1,3),
(45,23,2,2),
(46,24,2,3),
(47,24,6,2),
(48,24,3,1),
(49,25,4,1),
(50,25,5,2),
(51,25,2,3),
(52,26,1,2),
(53,27,6,1),
(54,27,3,1),
(55,27,1,2),
(56,27,2,1),
(57,28,8,3),
(58,29,7,3),
(59,30,2,2),
(60,30,7,2),
(61,30,6,2);


SELECT 'lokal' t, count(*) FROM lokal UNION ALL SELECT 'artikal', count(*) FROM artikal UNION ALL SELECT 'racun', count(*) FROM racun UNION ALL SELECT 'stavka_racuna', count(*) FROM stavka_racuna;
