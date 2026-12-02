--
-- PostgreSQL database dump
--

\restrict RKJsHd8iJk4fEl4UOdzscwhKAgjZjw2kjQ3I1wre7qKhpOzPjSmzpVpoPGvgSXp

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: moviegoers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.moviegoers (
    moviegoer_id integer NOT NULL,
    moviegoer_name character varying(100) NOT NULL,
    phone character varying(15),
    email character varying(255)
);


ALTER TABLE public.moviegoers OWNER TO postgres;

--
-- Name: moviegoers_moviegoer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.moviegoers ALTER COLUMN moviegoer_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moviegoers_moviegoer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: movies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.movies (
    movie_id integer NOT NULL,
    movie_title character varying(200) NOT NULL,
    genre character varying(50),
    language character varying(50),
    duration_minutes integer,
    release_date date,
    CONSTRAINT movies_duration_minutes_check CHECK ((duration_minutes > 0))
);


ALTER TABLE public.movies OWNER TO postgres;

--
-- Name: movies_movie_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.movies ALTER COLUMN movie_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.movies_movie_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: seats; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.seats (
    seat_id integer NOT NULL,
    theatre_id integer NOT NULL,
    screen_no integer NOT NULL,
    seat_number character varying(10) NOT NULL,
    seat_type character varying(30),
    ticket_price numeric(10,2) NOT NULL,
    CONSTRAINT seats_ticket_price_check CHECK ((ticket_price >= (0)::numeric))
);


ALTER TABLE public.seats OWNER TO postgres;

--
-- Name: seats_seat_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.seats ALTER COLUMN seat_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.seats_seat_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: shows; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shows (
    show_id integer NOT NULL,
    movie_id integer NOT NULL,
    theatre_id integer NOT NULL,
    show_date date NOT NULL,
    start_time time without time zone NOT NULL,
    screen_no integer NOT NULL
);


ALTER TABLE public.shows OWNER TO postgres;

--
-- Name: shows_show_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.shows ALTER COLUMN show_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.shows_show_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: theatres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.theatres (
    theatre_id integer NOT NULL,
    theatre_name character varying(150) NOT NULL,
    city character varying(100) NOT NULL,
    address text
);


ALTER TABLE public.theatres OWNER TO postgres;

--
-- Name: theatres_theatre_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.theatres ALTER COLUMN theatre_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.theatres_theatre_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tickets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tickets (
    ticket_id integer NOT NULL,
    show_id integer NOT NULL,
    seat_id integer NOT NULL,
    moviegoer_id integer NOT NULL,
    booked_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    ticket_status character varying(20) DEFAULT 'Booked'::character varying
);


ALTER TABLE public.tickets OWNER TO postgres;

--
-- Name: tickets_ticket_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.tickets ALTER COLUMN ticket_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tickets_ticket_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: moviegoers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.moviegoers (moviegoer_id, moviegoer_name, phone, email) FROM stdin;
1	Arjun Mehta	9876543210	arjun@example.com
2	Rahul Sharma	9876543211	rahul@example.com
3	Priya Patil	9876543212	priya@example.com
4	Amit Joshi	9876543213	amit@example.com
5	Sneha Kulkarni	9876543214	sneha@example.com
\.


--
-- Data for Name: movies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.movies (movie_id, movie_title, genre, language, duration_minutes, release_date) FROM stdin;
1	Inception	Sci-Fi	English	148	2010-07-16
2	Interstellar	Sci-Fi	English	169	2014-11-07
3	Dangal	Drama	Hindi	161	2016-12-23
4	3 Idiots	Comedy	Hindi	170	2009-12-25
5	Drishyam	Thriller	Hindi	163	2015-07-31
\.


--
-- Data for Name: seats; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.seats (seat_id, theatre_id, screen_no, seat_number, seat_type, ticket_price) FROM stdin;
1	1	1	A1	Premium	350.00
2	1	1	A2	Premium	350.00
3	1	1	B1	Regular	200.00
4	1	1	B2	Regular	200.00
5	1	1	C1	Economy	150.00
6	2	1	A1	Premium	300.00
7	2	1	A2	Premium	300.00
8	2	1	B1	Regular	180.00
9	3	2	A1	Premium	400.00
10	3	2	B1	Regular	220.00
11	4	1	A1	Premium	350.00
12	5	2	A1	Regular	200.00
\.


--
-- Data for Name: shows; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shows (show_id, movie_id, theatre_id, show_date, start_time, screen_no) FROM stdin;
1	1	1	2026-11-16	10:00:00	1
2	2	1	2026-11-16	14:00:00	1
3	3	2	2026-11-16	11:00:00	1
4	4	3	2026-11-16	18:00:00	2
5	5	4	2026-11-16	20:00:00	1
6	1	5	2026-11-16	21:00:00	2
\.


--
-- Data for Name: theatres; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.theatres (theatre_id, theatre_name, city, address) FROM stdin;
1	PVR Phoenix	Pune	Viman Nagar
2	INOX Westend	Pune	Aundh
3	Cinepolis	Pune	Seasons Mall
4	PVR Icon	Mumbai	Andheri
5	MovieMax	Mumbai	Thane
\.


--
-- Data for Name: tickets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tickets (ticket_id, show_id, seat_id, moviegoer_id, booked_at, ticket_status) FROM stdin;
1	1	1	1	2026-11-15 15:21:33.616003	Booked
2	1	2	2	2026-11-15 15:21:33.616003	Booked
3	1	3	3	2026-11-15 15:21:33.616003	Booked
4	2	1	4	2026-11-15 15:21:33.616003	Booked
5	2	2	5	2026-11-15 15:21:33.616003	Booked
6	3	6	1	2026-11-15 15:21:33.616003	Booked
7	3	7	2	2026-11-15 15:21:33.616003	Booked
8	4	9	3	2026-11-15 15:21:33.616003	Booked
9	5	11	4	2026-11-15 15:21:33.616003	Booked
10	6	12	5	2026-11-15 15:21:33.616003	Booked
15	1	4	4	2026-11-15 20:16:50.355287	Booked
24	4	10	1	2026-11-15 23:24:35.8605	Booked
25	2	4	4	2026-11-16 00:46:01.902485	Booked
\.


--
-- Name: moviegoers_moviegoer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.moviegoers_moviegoer_id_seq', 5, true);


--
-- Name: movies_movie_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.movies_movie_id_seq', 5, true);


--
-- Name: seats_seat_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.seats_seat_id_seq', 12, true);


--
-- Name: shows_show_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.shows_show_id_seq', 6, true);


--
-- Name: theatres_theatre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.theatres_theatre_id_seq', 5, true);


--
-- Name: tickets_ticket_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tickets_ticket_id_seq', 25, true);


--
-- Name: moviegoers moviegoers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moviegoers
    ADD CONSTRAINT moviegoers_email_key UNIQUE (email);


--
-- Name: moviegoers moviegoers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.moviegoers
    ADD CONSTRAINT moviegoers_pkey PRIMARY KEY (moviegoer_id);


--
-- Name: movies movies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movies
    ADD CONSTRAINT movies_pkey PRIMARY KEY (movie_id);


--
-- Name: seats seats_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seats
    ADD CONSTRAINT seats_pkey PRIMARY KEY (seat_id);


--
-- Name: seats seats_theatre_id_screen_no_seat_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seats
    ADD CONSTRAINT seats_theatre_id_screen_no_seat_number_key UNIQUE (theatre_id, screen_no, seat_number);


--
-- Name: shows shows_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shows
    ADD CONSTRAINT shows_pkey PRIMARY KEY (show_id);


--
-- Name: theatres theatres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.theatres
    ADD CONSTRAINT theatres_pkey PRIMARY KEY (theatre_id);


--
-- Name: tickets tickets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_pkey PRIMARY KEY (ticket_id);


--
-- Name: unique_active_show_seat; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX unique_active_show_seat ON public.tickets USING btree (show_id, seat_id) WHERE ((ticket_status)::text = 'Booked'::text);


--
-- Name: seats seats_theatre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seats
    ADD CONSTRAINT seats_theatre_id_fkey FOREIGN KEY (theatre_id) REFERENCES public.theatres(theatre_id);


--
-- Name: shows shows_movie_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shows
    ADD CONSTRAINT shows_movie_id_fkey FOREIGN KEY (movie_id) REFERENCES public.movies(movie_id);


--
-- Name: shows shows_theatre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shows
    ADD CONSTRAINT shows_theatre_id_fkey FOREIGN KEY (theatre_id) REFERENCES public.theatres(theatre_id);


--
-- Name: tickets tickets_moviegoer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_moviegoer_id_fkey FOREIGN KEY (moviegoer_id) REFERENCES public.moviegoers(moviegoer_id);


--
-- Name: tickets tickets_seat_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_seat_id_fkey FOREIGN KEY (seat_id) REFERENCES public.seats(seat_id);


--
-- Name: tickets tickets_show_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_show_id_fkey FOREIGN KEY (show_id) REFERENCES public.shows(show_id);


--
-- PostgreSQL database dump complete
--

\unrestrict RKJsHd8iJk4fEl4UOdzscwhKAgjZjw2kjQ3I1wre7qKhpOzPjSmzpVpoPGvgSXp

