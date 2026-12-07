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
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    size integer,
    age_in_millions_of_years integer,
    description text,
    is_spherical boolean,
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
    name character varying(50) NOT NULL,
    size integer,
    age_in_millions_of_years integer NOT NULL,
    diameter_in_light_years numeric,
    description text,
    is_spherical boolean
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
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    size integer,
    age_in_millions_of_years integer,
    description text,
    is_spherical boolean,
    distance_from_earth numeric,
    has_life boolean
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
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    size integer,
    age_in_millions_of_years integer,
    description text,
    is_spherical boolean,
    distance_from_earth numeric,
    has_life boolean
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
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    size integer,
    age_in_millions_of_years integer,
    description text,
    is_spherical boolean,
    distance_from_earth numeric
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

INSERT INTO public.asteroid VALUES (1, 'Ceres', 1, 940, 4570, 'Largest object in the main asteroid belt', true, 414000000);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 1, 525, 4560, 'Second-most-massive body in the asteroid belt', false, 353000000);
INSERT INTO public.asteroid VALUES (3, 'Eros', 1, 17, 4500, 'Near-Earth elongated stony asteroid', false, 26700000);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 100, 13600, 105700, 'Our home barred spiral galaxy', false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 120, 10000, 152000, 'Nearest major spiral galaxy to the Milky Way', false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 60, 12000, 61100, 'Small spiral galaxy in the Local Group', false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 80, 13250, 50000, 'Bright galaxy with a prominent dust lane', false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 75, 400, 76900, 'Grand-design spiral galaxy interacting with a companion', false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 200, 13240, 132000, 'Supergiant elliptical galaxy with a massive core', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3474, 4510, 'Earth only natural satellite', true, 384400, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22, 4500, 'Inner and larger moon of Mars', false, 78300000, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12, 4500, 'Smaller outer moon of Mars', false, 78300000, false);
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643, 4600, 'Volcanically active Galilean moon of Jupiter', true, 628700000, false);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3121, 4600, 'Icy moon with a subsurface liquid ocean', true, 628700000, false);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268, 4600, 'Largest moon in the Solar System', true, 628700000, false);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4820, 4600, 'Heavily cratered outer Galilean moon', true, 628700000, false);
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 167, 4500, 'Small irregular inner moon of Jupiter', false, 628700000, false);
INSERT INTO public.moon VALUES (9, 'Titan', 6, 5149, 4500, 'Largest moon of Saturn with a dense atmosphere', true, 1275000000, false);
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 504, 4500, 'Icy moon venting water plumes from its south pole', true, 1275000000, false);
INSERT INTO public.moon VALUES (11, 'Rhea', 6, 1527, 4500, 'Second-largest moon of Saturn', true, 1275000000, false);
INSERT INTO public.moon VALUES (12, 'Iapetus', 6, 1469, 4500, 'Saturn moon with striking two-tone coloration', true, 1275000000, false);
INSERT INTO public.moon VALUES (13, 'Dione', 6, 1122, 4500, 'Dense icy moon of Saturn', true, 1275000000, false);
INSERT INTO public.moon VALUES (14, 'Tethys', 6, 1062, 4500, 'Icy moon dominated by a giant impact crater', true, 1275000000, false);
INSERT INTO public.moon VALUES (15, 'Mimas', 6, 396, 4500, 'Small moon featuring the large Herschel crater', true, 1275000000, false);
INSERT INTO public.moon VALUES (16, 'Titania', 7, 1576, 4500, 'Largest moon of Uranus', true, 2723950000, false);
INSERT INTO public.moon VALUES (17, 'Oberon', 7, 1523, 4500, 'Outermost major moon of Uranus', true, 2723950000, false);
INSERT INTO public.moon VALUES (18, 'Miranda', 7, 471, 4500, 'Uranus moon with extreme cliffs and canyons', true, 2723950000, false);
INSERT INTO public.moon VALUES (19, 'Triton', 8, 2706, 4500, 'Largest moon of Neptune with a retrograde orbit', true, 4351400000, false);
INSERT INTO public.moon VALUES (20, 'Proteus', 8, 420, 4500, 'Irregularly shaped inner moon of Neptune', false, 4351400000, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 4879, 4500, 'Smallest and innermost planet of the Solar System', true, 91700000, false);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 12104, 4500, 'Hot rocky planet with a thick carbon dioxide atmosphere', true, 41400000, false);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 12740, 4540, 'Third planet from the Sun and only known world with life', true, 0, true);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 6779, 4600, 'Cold desert planet known as the Red Planet', true, 78300000, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 139820, 4600, 'Largest gas giant in the Solar System', true, 628700000, false);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 116460, 4500, 'Gas giant famous for its extensive ring system', true, 1275000000, false);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 50724, 4500, 'Ice giant rotating on its side', true, 2723950000, false);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 49244, 4500, 'Distant ice giant swept by supersonic winds', true, 4351400000, false);
INSERT INTO public.planet VALUES (9, 'Proxima Centuri b', 3, 13000, 4850, 'Exoplanet orbiting in the habitable zone of Proxima Centauri', true, 40175000000000, false);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 3, 28000, 4850, 'Super-Earth candidate on a wider orbit', true, 40175000000000, false);
INSERT INTO public.planet VALUES (11, 'Vega I', 4, 14500, 455, 'Hypothetical rocky world around Vega', true, 236900000000000, false);
INSERT INTO public.planet VALUES (12, 'Sirius Ab', 2, 22000, 242, 'Fictional exoplanet orbiting Sirius', true, 81370000000000, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 109, 4600, 'G-type main-sequence star at the center of our system', true, 0.0000158);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 171, 242, 'Brightest star in Earth night sky', true, 8.6);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 1, 15, 4850, 'Closest known red dwarf star to the Sun', true, 4.24);
INSERT INTO public.star VALUES (4, 'Vega', 1, 236, 455, 'Bright star in the constellation Lyra', true, 25.04);
INSERT INTO public.star VALUES (5, 'Alpheratz', 2, 270, 60, 'Brightest star in the Andromeda galaxy direction', true, 97);
INSERT INTO public.star VALUES (6, 'Mirach', 2, 100, 1500, 'Red giant star visible in northern skies', true, 199);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 4, true);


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
-- Name: asteroid asteroid_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

