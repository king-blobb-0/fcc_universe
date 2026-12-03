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
-- Name: colony; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.colony (
    colony_id integer NOT NULL,
    name character varying(30) NOT NULL,
    population integer,
    info text
);


ALTER TABLE public.colony OWNER TO freecodecamp;

--
-- Name: colony_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.colony_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.colony_id_seq OWNER TO freecodecamp;

--
-- Name: colony_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.colony_id_seq OWNED BY public.colony.colony_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    total_stars integer,
    radius numeric,
    info text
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
    name character varying(30) NOT NULL,
    radius numeric,
    info text,
    visited boolean,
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
    name character varying(30) NOT NULL,
    info text,
    has_life boolean,
    satellites integer,
    radius numeric,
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
    name character varying(30) NOT NULL,
    planets integer,
    radius numeric,
    info text,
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
-- Name: colony colony_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.colony ALTER COLUMN colony_id SET DEFAULT nextval('public.colony_id_seq'::regclass);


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
-- Data for Name: colony; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.colony VALUES (1, 'moon base', 2, 'on the moon eventually');
INSERT INTO public.colony VALUES (2, 'mars base', 100, 'hopefully');
INSERT INTO public.colony VALUES (3, 'solar base', 0, 'perfectly safe');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'milky way', 12345, 12345, 'our galaxy');
INSERT INTO public.galaxy VALUES (2, 'andromeda', 54321, 54321, 'their galaxy');
INSERT INTO public.galaxy VALUES (3, 'star wars', 2, 2, 'ruined by disney');
INSERT INTO public.galaxy VALUES (4, 'warhammer', 40000, 40000, 'grim dark future');
INSERT INTO public.galaxy VALUES (5, 'orion', 12, 333, 'is it a belt?');
INSERT INTO public.galaxy VALUES (6, 'cybertron', 1984, 99999, 'it IS a galaxy');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'luna', 10, 'our moon', true, 3);
INSERT INTO public.moon VALUES (2, 'cybertron', 1000, 'is also its own moon', true, 20);
INSERT INTO public.moon VALUES (3, 'moon base 2', 1000, 'eaten by unicron', true, 20);
INSERT INTO public.moon VALUES (4, 'moon base 1', 1000, 'blown up and eaten by unicron', true, 20);
INSERT INTO public.moon VALUES (5, 'unicrons head', 100, 'blown up by matrix', true, 20);
INSERT INTO public.moon VALUES (6, 'earth', 500, 'dark of the moon', true, 20);
INSERT INTO public.moon VALUES (7, 'phobos', 10, 'teleporters again', true, 4);
INSERT INTO public.moon VALUES (8, 'deimos', 10, 'more teleporters again', true, 4);
INSERT INTO public.moon VALUES (9, 'ganymede', 100, 'big moon', false, 5);
INSERT INTO public.moon VALUES (10, 'callisto', 100, 'big moon', false, 5);
INSERT INTO public.moon VALUES (11, 'io', 100, 'big moon', false, 5);
INSERT INTO public.moon VALUES (12, 'europa', 100, 'big moon', false, 5);
INSERT INTO public.moon VALUES (13, 'titan', 100, 'big moon', false, 6);
INSERT INTO public.moon VALUES (14, 'rhea', 100, 'big moon', false, 6);
INSERT INTO public.moon VALUES (15, 'iapetus', 100, 'big moon', false, 6);
INSERT INTO public.moon VALUES (16, 'dione', 100, 'big moon', false, 6);
INSERT INTO public.moon VALUES (17, 'tethys', 100, 'big moon', false, 6);
INSERT INTO public.moon VALUES (18, 'enceladus', 100, 'big moon', false, 6);
INSERT INTO public.moon VALUES (19, 'mimas', 100, 'big moon', false, 6);
INSERT INTO public.moon VALUES (20, 'phoebe', 100, 'big moon', false, 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'murcury', 'first', false, 0, 100, 1);
INSERT INTO public.planet VALUES (2, 'venus', 'second', true, 0, 80, 1);
INSERT INTO public.planet VALUES (3, 'earth', 'third', true, 189218, 200, 1);
INSERT INTO public.planet VALUES (4, 'mars', 'fourth', true, 2, 100, 1);
INSERT INTO public.planet VALUES (5, 'jupiter', 'fifth', true, 100, 1000, 1);
INSERT INTO public.planet VALUES (6, 'saturn', 'sixth', false, 50, 900, 1);
INSERT INTO public.planet VALUES (7, 'uranus', 'seventh', false, 10, 500, 1);
INSERT INTO public.planet VALUES (8, 'neptune', 'eighth', false, 10, 200, 1);
INSERT INTO public.planet VALUES (9, 'dead', 'nothing anymore', false, 0, 0, 2);
INSERT INTO public.planet VALUES (10, 'fake', 'i just need an entry', true, 99, 10000, 3);
INSERT INTO public.planet VALUES (11, 'tattooine', 'sand', true, 0, 100, 5);
INSERT INTO public.planet VALUES (12, 'coruscant', 'city', true, 0, 200, 5);
INSERT INTO public.planet VALUES (13, 'camino', 'water', true, 0, 300, 5);
INSERT INTO public.planet VALUES (14, 'endor', 'gas giant', false, 1, 1000, 5);
INSERT INTO public.planet VALUES (15, 'yavin iv', 'something', true, 1, 100, 5);
INSERT INTO public.planet VALUES (16, 'naboo', 'varied', true, 0, 100, 5);
INSERT INTO public.planet VALUES (17, 'mustufar', 'volcano', true, 0, 100, 5);
INSERT INTO public.planet VALUES (18, 'geonosis', 'more sand', true, 0, 100, 5);
INSERT INTO public.planet VALUES (19, 'all star wars', 'planets orbit the same star', true, 999, 999, 5);
INSERT INTO public.planet VALUES (20, 'cybertron', 'it really is a planet', true, 2, 10000, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'sol', 8, 123, 'our star', 1);
INSERT INTO public.star VALUES (2, 'saggitarius', 2, 444, 'is it a black hole', 1);
INSERT INTO public.star VALUES (3, 'red giant', 1, 323, 'type of star really', 2);
INSERT INTO public.star VALUES (4, 'red dwarf', 0, 111, 'TV show', 4);
INSERT INTO public.star VALUES (5, 'binary star', 1, 99, 'there are two', 3);
INSERT INTO public.star VALUES (6, 'cybertron', 1, 999, 'it is also a star', 6);


--
-- Name: colony_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.colony_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: colony colony_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.colony
    ADD CONSTRAINT colony_id_key UNIQUE (colony_id);


--
-- Name: colony colony_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.colony
    ADD CONSTRAINT colony_name_key UNIQUE (name);


--
-- Name: colony colony_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.colony
    ADD CONSTRAINT colony_pkey PRIMARY KEY (colony_id);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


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

