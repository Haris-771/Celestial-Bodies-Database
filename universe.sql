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
    name character varying(50) NOT NULL,
    age_in_million_years integer,
    galaxy_type text,
    description text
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
    orbital_period_days numeric,
    planet_id integer,
    description text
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
    description text,
    has_life boolean,
    is_spherical boolean,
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
-- Name: space_agency; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.space_agency (
    space_agency_id integer NOT NULL,
    name character varying(100) NOT NULL,
    country character varying(100),
    founded_year integer
);


ALTER TABLE public.space_agency OWNER TO freecodecamp;

--
-- Name: space_agency_agency_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.space_agency_agency_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.space_agency_agency_id_seq OWNER TO freecodecamp;

--
-- Name: space_agency_agency_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.space_agency_agency_id_seq OWNED BY public.space_agency.space_agency_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    temperature integer,
    galaxy_id integer,
    description text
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
-- Name: space_agency space_agency_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_agency ALTER COLUMN space_agency_id SET DEFAULT nextval('public.space_agency_agency_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'The Milky way', 13600, 'Spiral', 'Our home barred spiral galaxy, containing billions of stars including our Solar System.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 'Spiral', 'The largest companion to the Milky Way, on a direct collision course with us in billions of years.');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 10000, 'Spiral', 'The third-largest member of the Local Group, known for its high rate of star formation.');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 13000, 'Irregular', 'A satellite galaxy of the Milky Way, distorted by gravitational tides into a chaotic shape.');
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 13000, 'Irregular', 'A dwarf companion galaxy to the Milky Way, visible mostly from Earth''s Southern Hemisphere.');
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 11000, 'Elliptical', 'A massive, energetic galaxy famous for its dramatic dark dust lane and giant central black hole.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 27.32, 1, 'Earth''s only natural satellite, heavily cratered and driver of our ocean tides.');
INSERT INTO public.moon VALUES (2, 'Phobos', 0.32, 2, 'The larger, heavily cratered moon of Mars that orbits incredibly close to its planet.');
INSERT INTO public.moon VALUES (3, 'Deimos', 1.26, 2, 'The smaller, outermost moon of Mars, resembling a lumpy, dark asteroid.');
INSERT INTO public.moon VALUES (4, 'Io', 1.77, 3, 'The most volcanically active body in the solar system, covered in sulfur lakes.');
INSERT INTO public.moon VALUES (5, 'Europa', 3.55, 3, 'A smooth, icy moon harboring a massive subsurface liquid water ocean beneath its crust.');
INSERT INTO public.moon VALUES (6, 'Ganymede', 7.15, 3, 'The largest moon in the solar system, even bigger than the planet Mercury.');
INSERT INTO public.moon VALUES (7, 'Callisto', 16.69, 3, 'An ancient, heavily cratered ice world with one of the oldest surfaces in the solar system.');
INSERT INTO public.moon VALUES (8, 'Mimas', 0.94, 6, 'A small icy world famous for its massive Herschel crater, making it look like the Death Star.');
INSERT INTO public.moon VALUES (9, 'Enceladus', 1.37, 6, 'A brilliant white ice moon known for venting massive geysers of water vapor into space.');
INSERT INTO public.moon VALUES (10, 'Tethys', 1.89, 6, 'A heavily cratered Saturnian moon featuring the massive canyon Ithaca Chasma.');
INSERT INTO public.moon VALUES (11, 'Dione', 2.74, 6, 'A bright, icy moon with prominent cliffs created by ancient tectonic fracturing.');
INSERT INTO public.moon VALUES (12, 'Rhea', 4.52, 6, 'Saturn''s second-largest moon, heavily cratered with thin rings of oxygen and carbon dioxide.');
INSERT INTO public.moon VALUES (13, 'Titan', 15.95, 6, 'A giant moon wrapped in a thick atmosphere with liquid methane lakes on its surface.');
INSERT INTO public.moon VALUES (14, 'Iapetus', 79.33, 6, 'A bizarre, two-toned moon featuring a distinct dark hemisphere and a bright hemisphere.');
INSERT INTO public.moon VALUES (15, 'Miranda', 1.41, 7, 'A chaotic patchwork moon with deep canyons and a highly fractured, mismatched surface.');
INSERT INTO public.moon VALUES (16, 'Ariel', 2.52, 7, 'The brightest moon of Uranus, marked by complex valleys and geological ridges.');
INSERT INTO public.moon VALUES (17, 'Umbriel', 4.14, 7, 'A dark, heavily cratered moon of Uranus that reflects very little light.');
INSERT INTO public.moon VALUES (18, 'Titania', 8.71, 7, 'The largest moon of Uranus, cut by massive faults and rocky valleys.');
INSERT INTO public.moon VALUES (19, 'Oberon', 13.46, 7, 'The outermost large moon of Uranus, heavily cratered with ancient icy plains.');
INSERT INTO public.moon VALUES (20, 'Triton', 5.88, 8, 'A frozen moon with a retrograde orbit that erupts geysers of liquid nitrogen.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', ' Our home planet is a dynamic, water-rich world featuring a protective atmosphere and a solid rocky crust.', true, true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'Known as the Red Planet, it is a cold, desert world covered in iron oxide dust with ancient dried-up riverbeds.', false, true, 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', 'The largest planet in our solar system is a massive gas giant famous for its colorful cloud bands and the Great Red Spot storm.', false, true, 1);
INSERT INTO public.planet VALUES (4, 'Venus', 'Earth''s "twin" in size suffers from a runaway greenhouse effect, making it hot enough to melt lead.', false, true, 1);
INSERT INTO public.planet VALUES (5, 'Mercury', 'The closest planet to the Sun is a heavily cratered, airless ball of rock experiencing extreme temperature swings between day and night.', false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', ' A lightweight gas giant celebrated for its massive, complex, and highly visible ring system made of ice and rock.', false, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'An icy gas giant with a pale cyan hue that uniquely rotates completely on its side relative to its orbital plane.', false, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'The most distant planet from our Sun is a deep blue ice giant whipped by supersonic winds up to 1,200 miles per hour.', false, true, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centura b', 'The closest known exoplanet to Earth orbits within the habitable zone of our nearest neighboring star system.', false, true, 8);
INSERT INTO public.planet VALUES (10, 'Kepler 22b', 'A famous "Super-Earth" planet orbiting comfortably inside the habitable zone of a sun-like star 600 light-years away.', false, true, 9);
INSERT INTO public.planet VALUES (11, 'WASP 12b', 'A doomed, pitch-black "Hot Jupiter" orbiting so close to its host star that it is being actively stretched into an egg shape and consumed.', false, false, 10);
INSERT INTO public.planet VALUES (12, 'K2 18b', 'A sub-Neptune world that made headlines when space telescopes detected water vapor and potentially life-linked carbon molecules in its atmosphere.', false, true, 11);


--
-- Data for Name: space_agency; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.space_agency VALUES (1, 'NASA', 'USA', 1958);
INSERT INTO public.space_agency VALUES (2, 'ESA', 'Europe', 1975);
INSERT INTO public.space_agency VALUES (3, 'Roscosmos', 'Russia', 1992);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'The Sun', 5778, 1, 'Our home star, a yellow dwarf that provides the light and energy necessary for life on Earth.');
INSERT INTO public.star VALUES (2, 'Sirius A', 9940, 1, 'The brightest star in our night sky, a luminous main-sequence star twice as massive as the Sun.');
INSERT INTO public.star VALUES (3, 'PA-99-N2', 10000, 2, 'A distant giant star located in the Andromeda Galaxy, known for its role in microlensing events.');
INSERT INTO public.star VALUES (4, 'M33 B324', 25000, 3, 'An extremely bright hypergiant located in the Triangulum Galaxy, among the most luminous stars known.');
INSERT INTO public.star VALUES (5, 'R136a1', 53000, 4, 'The most massive and luminous known star in the universe, radiating millions of times more energy than the Sun.');
INSERT INTO public.star VALUES (6, 'HD 5980', 50000, 5, 'A massive, highly unstable binary star system located in the Small Magellanic Cloud.');
INSERT INTO public.star VALUES (7, 'Blue Cluster', 40000, 6, 'A dense, young cluster of burning blue supergiant stars emitting intense ultraviolet radiation.');
INSERT INTO public.star VALUES (8, 'Proxima Centauri', NULL, 1, 'The closest known star to our Sun, a faint and active red dwarf just 4.24 light-years away.');
INSERT INTO public.star VALUES (9, 'Keppler-22', NULL, 1, 'A stable, sun-like G-type star famous for hosting an Earth-sized planet in its habitable zone.');
INSERT INTO public.star VALUES (10, 'WASP-12', NULL, 1, 'A yellow dwarf star being rapidly distorted and consumed by its ultra-close "Hot Jupiter" companion.');
INSERT INTO public.star VALUES (11, 'K2-18', NULL, 1, 'A cool red dwarf star that gained fame for hosting a planet with water vapor in its atmosphere.');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 18, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: space_agency_agency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.space_agency_agency_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 11, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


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
-- Name: space_agency space_agency_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_agency
    ADD CONSTRAINT space_agency_name_key UNIQUE (name);


--
-- Name: space_agency space_agency_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.space_agency
    ADD CONSTRAINT space_agency_pkey PRIMARY KEY (space_agency_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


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

