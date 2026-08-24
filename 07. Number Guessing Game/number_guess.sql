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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    best_game integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (56, 67, 173);
INSERT INTO public.games VALUES (55, 66, 26);
INSERT INTO public.games VALUES (57, 68, 70);
INSERT INTO public.games VALUES (58, 69, 159);
INSERT INTO public.games VALUES (60, 71, 744);
INSERT INTO public.games VALUES (59, 70, 122);
INSERT INTO public.games VALUES (61, 72, 79);
INSERT INTO public.games VALUES (62, 73, 263);
INSERT INTO public.games VALUES (63, 74, 246);
INSERT INTO public.games VALUES (64, 75, 81);
INSERT INTO public.games VALUES (66, 77, 224);
INSERT INTO public.games VALUES (65, 76, 39);
INSERT INTO public.games VALUES (68, 79, 269);
INSERT INTO public.games VALUES (67, 78, 440);
INSERT INTO public.games VALUES (69, 80, 404);
INSERT INTO public.games VALUES (70, 81, 598);
INSERT INTO public.games VALUES (71, 82, 943);
INSERT INTO public.games VALUES (72, 83, 884);
INSERT INTO public.games VALUES (74, 85, 291);
INSERT INTO public.games VALUES (73, 84, 4);
INSERT INTO public.games VALUES (76, 87, 198);
INSERT INTO public.games VALUES (75, 86, 19);
INSERT INTO public.games VALUES (78, 89, 25);
INSERT INTO public.games VALUES (77, 88, 37);
INSERT INTO public.games VALUES (80, 91, 36);
INSERT INTO public.games VALUES (81, 92, 311);
INSERT INTO public.games VALUES (82, 93, 87);
INSERT INTO public.games VALUES (83, 94, 9);
INSERT INTO public.games VALUES (85, 96, 684);
INSERT INTO public.games VALUES (84, 95, 217);
INSERT INTO public.games VALUES (86, 97, 337);
INSERT INTO public.games VALUES (87, 98, 212);
INSERT INTO public.games VALUES (88, 99, 60);
INSERT INTO public.games VALUES (89, 100, 78);
INSERT INTO public.games VALUES (79, 90, 10);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (67, 'user_1787569247407', 2);
INSERT INTO public.users VALUES (66, 'user_1787569247408', 5);
INSERT INTO public.users VALUES (87, 'user_1787569661331', 2);
INSERT INTO public.users VALUES (69, 'user_1787569380425', 2);
INSERT INTO public.users VALUES (86, 'user_1787569661332', 5);
INSERT INTO public.users VALUES (68, 'user_1787569380426', 5);
INSERT INTO public.users VALUES (71, 'user_1787569403793', 2);
INSERT INTO public.users VALUES (89, 'user_1787569790509', 2);
INSERT INTO public.users VALUES (70, 'user_1787569403794', 5);
INSERT INTO public.users VALUES (88, 'user_1787569790510', 5);
INSERT INTO public.users VALUES (73, 'user_1787569421408', 2);
INSERT INTO public.users VALUES (72, 'user_1787569421409', 5);
INSERT INTO public.users VALUES (75, 'user_1787569431764', 2);
INSERT INTO public.users VALUES (74, 'user_1787569431765', 5);
INSERT INTO public.users VALUES (92, 'user_1787570144321', 2);
INSERT INTO public.users VALUES (77, 'user_1787569472483', 2);
INSERT INTO public.users VALUES (91, 'user_1787570144322', 5);
INSERT INTO public.users VALUES (76, 'user_1787569472484', 5);
INSERT INTO public.users VALUES (79, 'user_1787569532947', 2);
INSERT INTO public.users VALUES (94, 'user_1787570246842', 2);
INSERT INTO public.users VALUES (78, 'user_1787569532948', 5);
INSERT INTO public.users VALUES (80, 'user_1787569566613', 1);
INSERT INTO public.users VALUES (81, 'user_1787569566612', 1);
INSERT INTO public.users VALUES (82, 'user_1787569577797', 1);
INSERT INTO public.users VALUES (83, 'user_1787569577796', 1);
INSERT INTO public.users VALUES (93, 'user_1787570246843', 5);
INSERT INTO public.users VALUES (85, 'user_1787569586166', 2);
INSERT INTO public.users VALUES (84, 'user_1787569586167', 5);
INSERT INTO public.users VALUES (96, 'user_1787570265361', 2);
INSERT INTO public.users VALUES (95, 'user_1787570265362', 5);
INSERT INTO public.users VALUES (98, 'user_1787570293368', 2);
INSERT INTO public.users VALUES (97, 'user_1787570293369', 5);
INSERT INTO public.users VALUES (100, 'user_1787570555718', 2);
INSERT INTO public.users VALUES (99, 'user_1787570555719', 5);
INSERT INTO public.users VALUES (90, 'lando', 2);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 89, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 100, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

