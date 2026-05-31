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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    diameter_ly integer NOT NULL,
    has_supermassive_black_hole boolean,
    supercluster_id integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer,
    is_spherical boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    diameter_km integer NOT NULL,
    star_id integer NOT NULL,
    has_rings boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    solar_mass numeric(6,2),
    galaxy_id integer NOT NULL,
    catalogue_number character varying(30)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: supercluster; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.supercluster (
    supercluster_id integer NOT NULL,
    name character varying(30) NOT NULL,
    diameter_ly integer NOT NULL
);


ALTER TABLE public.supercluster OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 105700, true, 1);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 220000, true, 1);
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 49000, true, 2);
INSERT INTO public.galaxy VALUES (4, 'Triangulum', 60000, true, 1);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 76000, true, 2);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 170000, true, 2);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 1, 3474, true);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 22, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 12, false);
INSERT INTO public.moon VALUES (4, 'Io', 9, 3643, true);
INSERT INTO public.moon VALUES (5, 'Europa', 9, 3122, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 9, 5268, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 9, 4821, true);
INSERT INTO public.moon VALUES (8, 'Amalthea', 9, 167, false);
INSERT INTO public.moon VALUES (9, 'Himalia', 9, 170, false);
INSERT INTO public.moon VALUES (10, 'Titan', 10, 5150, true);
INSERT INTO public.moon VALUES (11, 'Enceladus', 10, 504, true);
INSERT INTO public.moon VALUES (12, 'Mimas', 10, 396, true);
INSERT INTO public.moon VALUES (13, 'Rhea', 10, 1528, true);
INSERT INTO public.moon VALUES (14, 'Iapetus', 10, 1469, true);
INSERT INTO public.moon VALUES (15, 'Titania', 11, 1578, true);
INSERT INTO public.moon VALUES (16, 'Oberon', 11, 1523, true);
INSERT INTO public.moon VALUES (17, 'Umbriel', 11, 1169, true);
INSERT INTO public.moon VALUES (18, 'Triton', 12, 2707, true);
INSERT INTO public.moon VALUES (19, 'Proteus', 12, 420, false);
INSERT INTO public.moon VALUES (20, 'Nereid', 12, 340, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 12742, 1, false);
INSERT INTO public.planet VALUES (2, 'Mars', 6779, 1, false);
INSERT INTO public.planet VALUES (3, 'Proxima b', 11400, 2, false);
INSERT INTO public.planet VALUES (4, 'Sirius Planet A', 18000, 3, false);
INSERT INTO public.planet VALUES (5, 'Andromeda Prime', 25000, 4, true);
INSERT INTO public.planet VALUES (6, 'Whirlpool Beta', 3200, 5, true);
INSERT INTO public.planet VALUES (7, 'Mercury', 4879, 1, false);
INSERT INTO public.planet VALUES (8, 'Venus', 12104, 1, false);
INSERT INTO public.planet VALUES (9, 'Jupiter', 139820, 1, true);
INSERT INTO public.planet VALUES (10, 'Saturn', 116460, 1, true);
INSERT INTO public.planet VALUES (11, 'Uranus', 50724, 1, true);
INSERT INTO public.planet VALUES (12, 'Neptune', 49244, 1, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1.00, 1, 'SOL-001');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 0.12, 1, 'GL551');
INSERT INTO public.star VALUES (3, 'Sirius A', 2.06, 1, 'HD48915');
INSERT INTO public.star VALUES (4, 'Andromeda Star A', 1.75, 2, 'AND-001');
INSERT INTO public.star VALUES (5, 'Whirlpool Star A', 3.20, 5, 'WHL-001');
INSERT INTO public.star VALUES (6, 'Betelgeuse', 16.50, 1, 'HD39801');


--
-- Data for Name: supercluster; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.supercluster VALUES (1, 'Laniakea', 520000000);
INSERT INTO public.supercluster VALUES (2, 'Virgo', 110000000);
INSERT INTO public.supercluster VALUES (3, 'Shapley', 650000000);
INSERT INTO public.supercluster VALUES (4, 'Hercules', 330000000);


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
-- Name: star star_catalogue_number_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_catalogue_number_key UNIQUE (catalogue_number);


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
-- Name: supercluster supercluster_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supercluster
    ADD CONSTRAINT supercluster_name_key UNIQUE (name);


--
-- Name: supercluster supercluster_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supercluster
    ADD CONSTRAINT supercluster_pkey PRIMARY KEY (supercluster_id);


--
-- Name: galaxy galaxy_supercluster_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_supercluster_id_fkey FOREIGN KEY (supercluster_id) REFERENCES public.supercluster(supercluster_id);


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

