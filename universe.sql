--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    age_in_million_of_years integer,
    distance_from_earth numeric
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    has_life boolean,
    age_in_million_of_years integer,
    distance_from_earth numeric
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    has_life boolean,
    age_in_million_of_years integer,
    distance_from_earth numeric,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    has_life boolean,
    age_in_million_of_years integer,
    distance_from_earth numeric,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    description text,
    has_life boolean,
    age_in_million_of_years integer,
    distance_from_earth numeric,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'fran', 'el gordo ebrio', 39, 123124125);
INSERT INTO public.asteroid VALUES (2, 'gugi', 'buen tipo y laburante', 37, 0);
INSERT INTO public.asteroid VALUES (3, 'manu', 'genio, rompio el sistema', 33, 0);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'galaxia espiral que contiene nuestro sitema solar', true, 13000, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'gran galaxia espiral cercana a la via lactea', false, 10000, 2600000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'galaxia espiral del grupo local', false, 12000, 2723000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero galaxy', 'galaxia con un prominente anillo de polvo', false, 9000, 28000000);
INSERT INTO public.galaxy VALUES (5, 'Whirpool Galaxy', 'galaxia espiral', false, 9000, 23000000);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel Galaxy', 'gran galaxia espiral', false, 8000, 21000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'satelite natural de la tierra', false, 4500, 0, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'luna de marte', false, 4500, 78000000, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Luna de marte', false, 4500, 78000000, 4);
INSERT INTO public.moon VALUES (4, 'lo', 'luna volcanica', false, 4500, 60000000, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'luna helada de jupiter', false, 4500, 6000000, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Gran luna del sistema solar', false, 4500, 60000000, 5);
INSERT INTO public.moon VALUES (8, 'Callisto', 'de jupiter', false, 4500, 600000, 5);
INSERT INTO public.moon VALUES (9, 'Titan', 'atmosfera chunga', false, 45000, 1200000000, 6);
INSERT INTO public.moon VALUES (10, 'Rhea', 'luna helada de saturno', false, 4500, 1200000000, 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 'luna con geysers de hielo', false, 4500, 12000000000, 6);
INSERT INTO public.moon VALUES (12, 'Dione', 'luna helada de saturno', false, 4500, 1200000000, 6);
INSERT INTO public.moon VALUES (13, 'Tethys', 'pequeñaluna de saturno', false, 4500, 12000000, 6);
INSERT INTO public.moon VALUES (14, 'Mimas', 'pequeña lunarda', false, 4500, 12000000, 6);
INSERT INTO public.moon VALUES (15, 'Iapetus', 'luna distante de saturno', false, 4500, 1200000000, 6);
INSERT INTO public.moon VALUES (16, 'Titania', 'gran lunadeunaro', false, 4500, 2700000000, 10);
INSERT INTO public.moon VALUES (17, 'Oberon', 'luna lejannao', false, 4500, 27000000000, 10);
INSERT INTO public.moon VALUES (18, 'Triton', 'Gran luna de neptuno', false, 4500, 43000000000, 11);
INSERT INTO public.moon VALUES (19, 'Charon', 'luna de pluton', false, 4500, 59000000000, 12);
INSERT INTO public.moon VALUES (20, 'Nereid', 'irregular de neptuno', false, 4500, 439000000000, 11);
INSERT INTO public.moon VALUES (21, 'Miranda', 'pequeña de urano', false, 4500, 270000000000, 10);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 'pequeño planeta rocoso', false, 4500, 77, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'planeta caliente', false, 4500, 41, 1);
INSERT INTO public.planet VALUES (3, 'Tierra', 'planeta con vida', true, 4500, 0, 1);
INSERT INTO public.planet VALUES (4, 'Marte', 'planeta rojo', false, 4500, 78, 1);
INSERT INTO public.planet VALUES (5, 'Kepler22b', 'exoplaneta habitable', false, 6000, 620000000, 2);
INSERT INTO public.planet VALUES (6, 'proxima b', 'exoplaneta que orbita proxima centauri', false, 4800, 4000000, 2);
INSERT INTO public.planet VALUES (7, 'sirius b planet', 'planeta enano', false, 7000, 86100, 3);
INSERT INTO public.planet VALUES (8, 'Vega prime', 'planeta ficticio', false, 5000, 250000, 4);
INSERT INTO public.planet VALUES (9, 'Polaris World', 'otro ficticio', false, 6000, 4330000, 5);
INSERT INTO public.planet VALUES (10, 'Antares I', 'Otro planeta ficticio', false, 7000, 5500000, 6);
INSERT INTO public.planet VALUES (11, 'Titania', 'planeta helado', false, 4000, 90000000000, 3);
INSERT INTO public.planet VALUES (12, 'Nova Terra', 'planeta ficticio 4', false, 5200, 12000000000, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 'la estrella en el centro de nuestro sistema solar', false, 4600, 0, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Super brillante', false, 242, 86100, 2);
INSERT INTO public.star VALUES (3, 'Betelguese', 'Roja super gigante', false, 8500, 6425000, 3);
INSERT INTO public.star VALUES (4, 'Vega', 'brillante azul', false, 455, 250000, 4);
INSERT INTO public.star VALUES (5, 'Polaris', 'la estrella del norte', false, 7000, 4330000, 5);
INSERT INTO public.star VALUES (6, 'Antares', 'Gigante roja de escorpio', false, 12000, 5500000, 6);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

