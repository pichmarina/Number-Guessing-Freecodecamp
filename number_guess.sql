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
    user_id integer NOT NULL,
    guesses integer NOT NULL,
    played_at timestamp without time zone DEFAULT now()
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
    username character varying(22) NOT NULL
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

INSERT INTO public.games VALUES (1, 1, 116, '2025-11-12 00:15:41.301377');
INSERT INTO public.games VALUES (2, 1, 51, '2025-11-12 00:15:41.38262');
INSERT INTO public.games VALUES (3, 2, 584, '2025-11-12 00:15:41.482618');
INSERT INTO public.games VALUES (4, 2, 493, '2025-11-12 00:15:41.576476');
INSERT INTO public.games VALUES (5, 1, 557, '2025-11-12 00:15:41.669359');
INSERT INTO public.games VALUES (6, 1, 681, '2025-11-12 00:15:41.771256');
INSERT INTO public.games VALUES (7, 1, 450, '2025-11-12 00:15:41.863808');
INSERT INTO public.games VALUES (8, 3, 500, '2025-11-12 00:16:40.394462');
INSERT INTO public.games VALUES (9, 3, 63, '2025-11-12 00:16:40.47386');
INSERT INTO public.games VALUES (10, 4, 244, '2025-11-12 00:16:40.558454');
INSERT INTO public.games VALUES (11, 4, 317, '2025-11-12 00:16:40.644706');
INSERT INTO public.games VALUES (12, 3, 936, '2025-11-12 00:16:40.761769');
INSERT INTO public.games VALUES (13, 3, 522, '2025-11-12 00:16:40.886484');
INSERT INTO public.games VALUES (14, 3, 10, '2025-11-12 00:16:41.007785');
INSERT INTO public.games VALUES (15, 5, 13, '2025-11-12 00:17:27.68589');
INSERT INTO public.games VALUES (16, 6, 713, '2025-11-12 00:17:33.376331');
INSERT INTO public.games VALUES (17, 6, 858, '2025-11-12 00:17:33.492652');
INSERT INTO public.games VALUES (18, 7, 558, '2025-11-12 00:17:33.594728');
INSERT INTO public.games VALUES (19, 7, 333, '2025-11-12 00:17:33.680605');
INSERT INTO public.games VALUES (20, 6, 566, '2025-11-12 00:17:33.776713');
INSERT INTO public.games VALUES (21, 6, 491, '2025-11-12 00:17:33.868617');
INSERT INTO public.games VALUES (22, 6, 751, '2025-11-12 00:17:33.968696');


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1762924541199');
INSERT INTO public.users VALUES (2, 'user_1762924541198');
INSERT INTO public.users VALUES (3, 'user_1762924600275');
INSERT INTO public.users VALUES (4, 'user_1762924600274');
INSERT INTO public.users VALUES (5, 'Rina');
INSERT INTO public.users VALUES (6, 'user_1762924653243');
INSERT INTO public.users VALUES (7, 'user_1762924653242');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 22, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 7, true);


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
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

