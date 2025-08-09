--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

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
-- Name: funcionarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.funcionarios (
    id integer NOT NULL,
    nome character varying(100),
    email character varying(100),
    cpf character varying(14),
    salario numeric(10,2),
    religiao character varying(50)
);


ALTER TABLE public.funcionarios OWNER TO postgres;

--
-- Name: funcionarios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.funcionarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.funcionarios_id_seq OWNER TO postgres;

--
-- Name: funcionarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.funcionarios_id_seq OWNED BY public.funcionarios.id;


--
-- Name: funcionarios_mascarados; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.funcionarios_mascarados AS
 SELECT nome,
    concat("substring"((email)::text, 1, 3), '*****@*****.com') AS email,
    concat('***.***.', "substring"((cpf)::text, 9, 3), '-**') AS cpf,
    'Confidencial'::text AS salario,
    'Confidencial'::text AS religiao
   FROM public.funcionarios;


ALTER VIEW public.funcionarios_mascarados OWNER TO postgres;

--
-- Name: funcionarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.funcionarios ALTER COLUMN id SET DEFAULT nextval('public.funcionarios_id_seq'::regclass);


--
-- Data for Name: funcionarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.funcionarios (id, nome, email, cpf, salario, religiao) FROM stdin;
1	João Silva	joao.silva@email.com	123.456.789-00	5000.00	Católico
2	Maria Souza	maria.souza@email.com	987.654.321-00	6500.00	Evangélica
3	João Silva	joao.silva@email.com	123.456.789-00	5000.00	Católico
4	Maria Souza	maria.souza@email.com	987.654.321-00	6500.00	Evangélica
5	Carlos Pereira	carlos.pereira@email.com	111.222.333-44	7200.00	Ateu
6	Ana Oliveira	ana.oliveira@email.com	555.666.777-88	4800.00	Espírita
7	Paulo Lima	paulo.lima@email.com	999.888.777-66	5300.00	Budista
\.


--
-- Name: funcionarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.funcionarios_id_seq', 7, true);


--
-- Name: funcionarios funcionarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.funcionarios
    ADD CONSTRAINT funcionarios_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

