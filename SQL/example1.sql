

CREATE SCHEMA IF NOT EXISTS parcijalni;
USE parcijalni;


CREATE TABLE IF NOT EXISTS drzava (
    id INTEGER(11) AUTO_INCREMENT NOT NULL,
    cod INTEGER(11) NOT NULL,
    naziv VARCHAR(200) NOT NULL,
    PRIMARY KEY (id)
);



CREATE TABLE IF NOT EXISTS film (
    id INTEGER(11) AUTO_INCREMENT NOT NULL,
    naziv VARCHAR(200) NOT NULL,
    godina INTEGER(11) NOT NULL,
    zanr VARCHAR(100) NOT NULL,
    drzava_porekla INTEGER(11) NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (drzava_porekla) REFERENCES drzava(id)
);



CREATE TABLE IF NOT EXISTS glumac (
    id INTEGER(11) AUTO_INCREMENT NOT NULL,
    ime VARCHAR(200) NOT NULL,
    prezime VARCHAR(200) NOT NULL,
    godina_rodjenja INTEGER(11) NOT NULL,
    pol VARCHAR(20) NOT NULL,
    drzavljanin INTEGER(11) NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (drzavljanin) REFERENCES drzava(id)
);



CREATE TABLE IF NOT EXISTS film_glumac (
    film_id INTEGER(11) NOT NULL,
    glumac_id INTEGER(11) NOT NULL,
    PRIMARY KEY (film_id, glumac_id),
    FOREIGN KEY (film_id) REFERENCES film(id),
    FOREIGN KEY (glumac_id) REFERENCES glumac(id)
);



INSERT INTO drzava (cod, naziv) VALUES (381, 'Srbija');
INSERT INTO drzava (cod, naziv) VALUES (485, 'SAD');
INSERT INTO drzava (cod, naziv) VALUES (385, 'Italija');
INSERT INTO drzava (cod, naziv) VALUES (387, 'Bosna');
INSERT INTO drzava (cod, naziv) VALUES (389, 'Francuska');

INSERT INTO film (naziv, godina, zanr, drzava_porekla) VALUES ('Silom otac', 1973, 'komedija', 1);
INSERT INTO film (naziv, godina, zanr, drzava_porekla) VALUES ('Vratice se rode', 2005, 'komedija', 1);
INSERT INTO film (naziv, godina, zanr, drzava_porekla) VALUES ('Matrix', 1999, 'naucna fantastika', 2);
INSERT INTO film (naziv, godina, zanr, drzava_porekla) VALUES ('Oteta', 2010, 'akcioni', 2);
INSERT INTO film (naziv, godina, zanr, drzava_porekla) VALUES ('Otac', 2019, 'akcioni', 1);

INSERT INTO glumac (ime, prezime, godina_rodjenja, pol, drzavljanin) VALUES ('Ljubisa', 'Samardzic', 1953, 'muski', 1);
INSERT INTO glumac (ime, prezime, godina_rodjenja, pol, drzavljanin) VALUES ('Nikola', 'Kojo', 1963, 'muski', 1);
INSERT INTO glumac (ime, prezime, godina_rodjenja, pol, drzavljanin) VALUES ('Milena', 'Dravic', 1953, 'zenski', 1);
INSERT INTO glumac (ime, prezime, godina_rodjenja, pol, drzavljanin) VALUES ('Kijanu', 'Rivs', 1963, 'muski', 2);
INSERT INTO glumac (ime, prezime, godina_rodjenja, pol, drzavljanin) VALUES ('Monika', 'Beluci', 1953, 'zenski', 3);
INSERT INTO glumac (ime, prezime, godina_rodjenja, pol, drzavljanin) VALUES ('Andjelina', 'Dzoli', 1963, 'zenski', 2);
INSERT INTO glumac (ime, prezime, godina_rodjenja, pol, drzavljanin) VALUES ('Pera', 'Samardzic', 2015, 'muski', 1);
INSERT INTO glumac (ime, prezime, godina_rodjenja, pol, drzavljanin) VALUES ('Dzej', 'Lo', 1953, 'zenski', 2);

INSERT INTO film_glumac (film_id, glumac_id) VALUES (1,1);
INSERT INTO film_glumac (film_id, glumac_id) VALUES (1,3);
INSERT INTO film_glumac (film_id, glumac_id) VALUES (3,4);
INSERT INTO film_glumac (film_id, glumac_id) VALUES (3,6);
INSERT INTO film_glumac (film_id, glumac_id) VALUES (4,6);
INSERT INTO film_glumac (film_id, glumac_id) VALUES (2,7);
INSERT INTO film_glumac (film_id, glumac_id) VALUES (5,8);



SELECT * FROM film WHERE zanr = 'komedija';

SELECT * FROM glumac WHERE godina_rodjenja < 1990;

SELECT * FROM glumac WHERE pol = 'zenski' AND drzavljanin = 2;

SELECT * FROM film WHERE godina >= 2018 AND drzava_porekla = 1;

SELECT d.naziv, COUNT(f.drzava_porekla) 
FROM film f 
RIGHT JOIN drzava d ON f.drzava_porekla = d.id
GROUP BY d.id;

SELECT f.*
FROM film f
JOIN film_glumac fg ON fg.film_id = f.id
JOIN glumac g ON fg.glumac_id = g.id
WHERE g.drzavljanin = f.drzava_porekla;

DROP TABLE IF EXISTS film_glumac;
DROP TABLE IF EXISTS film;
DROP TABLE IF EXISTS glumac;
DROP TABLE IF EXISTS drzava;

DROP SCHEMA parcijalni;

