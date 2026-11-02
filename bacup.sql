--
-- PostgreSQL database cluster dump
--

-- Started on 2026-11-02 14:27:17

\restrict bAyUWhzTDG05IVQWFXA7Ch4q7f6ZcyvM6vbGx5vRbbA7HCc5fYKe8Wi3fw5dC5z

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE user1;
ALTER ROLE user1 WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:sVnSRJuavIvAIh1kjHUrhQ==$3pfWbmfw3sGX9h54X+OrSvrwH2zEelrUv4B+Hlf1VDI=:c6d8LwZt1orxQ6+LHJ3Q/H7c2tbrntUN9146KGQz7J8=';

--
-- User Configurations
--








\unrestrict bAyUWhzTDG05IVQWFXA7Ch4q7f6ZcyvM6vbGx5vRbbA7HCc5fYKe8Wi3fw5dC5z

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict KQd4NazMZY0NI2FtAEp2JAHlwMCsMrSLbFcNliYHD5gi1m4zqQNkLXgmZbhgEvK

-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-11-02 14:27:17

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

-- Completed on 2026-11-02 14:27:18

--
-- PostgreSQL database dump complete
--

\unrestrict KQd4NazMZY0NI2FtAEp2JAHlwMCsMrSLbFcNliYHD5gi1m4zqQNkLXgmZbhgEvK

--
-- Database "MyDataBase" dump
--

--
-- PostgreSQL database dump
--

\restrict 6RiQFMyj9041RErm8kYd2O2UAF4vnguCGJIkTdy52MF7pXKnQcsLrc8SPpt6SSD

-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-11-02 14:27:18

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

--
-- TOC entry 3570 (class 1262 OID 16384)
-- Name: MyDataBase; Type: DATABASE; Schema: -; Owner: user1
--

CREATE DATABASE "MyDataBase" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE "MyDataBase" OWNER TO user1;

\unrestrict 6RiQFMyj9041RErm8kYd2O2UAF4vnguCGJIkTdy52MF7pXKnQcsLrc8SPpt6SSD
\connect "MyDataBase"
\restrict 6RiQFMyj9041RErm8kYd2O2UAF4vnguCGJIkTdy52MF7pXKnQcsLrc8SPpt6SSD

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

--
-- TOC entry 876 (class 1247 OID 17842)
-- Name: d_full_name; Type: DOMAIN; Schema: public; Owner: user1
--

CREATE DOMAIN public.d_full_name AS character varying(100)
	CONSTRAINT d_full_name_check CHECK ((char_length(TRIM(BOTH FROM VALUE)) > 0));


ALTER DOMAIN public.d_full_name OWNER TO user1;

--
-- TOC entry 868 (class 1247 OID 17836)
-- Name: d_login; Type: DOMAIN; Schema: public; Owner: user1
--

CREATE DOMAIN public.d_login AS character varying(50)
	CONSTRAINT d_login_check CHECK ((char_length(TRIM(BOTH FROM VALUE)) >= 3));


ALTER DOMAIN public.d_login OWNER TO user1;

--
-- TOC entry 880 (class 1247 OID 17845)
-- Name: d_name; Type: DOMAIN; Schema: public; Owner: user1
--

CREATE DOMAIN public.d_name AS character varying(50)
	CONSTRAINT d_name_check CHECK ((char_length(TRIM(BOTH FROM VALUE)) > 0));


ALTER DOMAIN public.d_name OWNER TO user1;

--
-- TOC entry 872 (class 1247 OID 17839)
-- Name: d_password_hash; Type: DOMAIN; Schema: public; Owner: user1
--

CREATE DOMAIN public.d_password_hash AS character varying(255)
	CONSTRAINT d_password_hash_check CHECK ((char_length((VALUE)::text) >= 8));


ALTER DOMAIN public.d_password_hash OWNER TO user1;

--
-- TOC entry 884 (class 1247 OID 17848)
-- Name: d_phone; Type: DOMAIN; Schema: public; Owner: user1
--

CREATE DOMAIN public.d_phone AS character varying(16)
	CONSTRAINT d_phone_check CHECK (((VALUE)::text ~ '^\+?[0-9]{10,15}$'::text));


ALTER DOMAIN public.d_phone OWNER TO user1;

--
-- TOC entry 235 (class 1255 OID 18008)
-- Name: prevent_id_change(); Type: FUNCTION; Schema: public; Owner: user1
--

CREATE FUNCTION public.prevent_id_change() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF to_jsonb(NEW)->>TG_ARGV[0] IS DISTINCT FROM to_jsonb(OLD)->>TG_ARGV[0] THEN
        RAISE EXCEPTION 'Изменение идентификатора (%) запрещено', TG_ARGV[0];
    END IF;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.prevent_id_change() OWNER TO user1;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 17862)
-- Name: contact_groups; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.contact_groups (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.contact_groups OWNER TO user1;

--
-- TOC entry 221 (class 1259 OID 17861)
-- Name: contact_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.contact_groups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contact_groups_id_seq OWNER TO user1;

--
-- TOC entry 3571 (class 0 OID 0)
-- Dependencies: 221
-- Name: contact_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.contact_groups_id_seq OWNED BY public.contact_groups.id;


--
-- TOC entry 234 (class 1259 OID 17965)
-- Name: contact_requests; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.contact_requests (
    id integer NOT NULL,
    user_id integer NOT NULL,
    manager_id integer,
    admin_id integer,
    status_id integer DEFAULT 1 NOT NULL,
    last_name public.d_name NOT NULL,
    first_name public.d_name NOT NULL,
    phone public.d_phone NOT NULL,
    group_id integer NOT NULL
);


ALTER TABLE public.contact_requests OWNER TO user1;

--
-- TOC entry 233 (class 1259 OID 17964)
-- Name: contact_requests_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.contact_requests_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contact_requests_id_seq OWNER TO user1;

--
-- TOC entry 3572 (class 0 OID 0)
-- Dependencies: 233
-- Name: contact_requests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.contact_requests_id_seq OWNED BY public.contact_requests.id;


--
-- TOC entry 230 (class 1259 OID 17916)
-- Name: contacts; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.contacts (
    id integer NOT NULL,
    last_name public.d_name NOT NULL,
    first_name public.d_name NOT NULL,
    group_id integer NOT NULL,
    created_by integer NOT NULL
);


ALTER TABLE public.contacts OWNER TO user1;

--
-- TOC entry 229 (class 1259 OID 17915)
-- Name: contacts_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.contacts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.contacts_id_seq OWNER TO user1;

--
-- TOC entry 3573 (class 0 OID 0)
-- Dependencies: 229
-- Name: contacts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.contacts_id_seq OWNED BY public.contacts.id;


--
-- TOC entry 224 (class 1259 OID 17873)
-- Name: phone_types; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.phone_types (
    id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.phone_types OWNER TO user1;

--
-- TOC entry 223 (class 1259 OID 17872)
-- Name: phone_types_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.phone_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.phone_types_id_seq OWNER TO user1;

--
-- TOC entry 3574 (class 0 OID 0)
-- Dependencies: 223
-- Name: phone_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.phone_types_id_seq OWNED BY public.phone_types.id;


--
-- TOC entry 232 (class 1259 OID 17940)
-- Name: phones; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.phones (
    id integer NOT NULL,
    contact_id integer NOT NULL,
    phone_type_id integer NOT NULL,
    number public.d_phone NOT NULL
);


ALTER TABLE public.phones OWNER TO user1;

--
-- TOC entry 231 (class 1259 OID 17939)
-- Name: phones_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.phones_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.phones_id_seq OWNER TO user1;

--
-- TOC entry 3575 (class 0 OID 0)
-- Dependencies: 231
-- Name: phones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.phones_id_seq OWNED BY public.phones.id;


--
-- TOC entry 226 (class 1259 OID 17884)
-- Name: request_statuses; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.request_statuses (
    id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.request_statuses OWNER TO user1;

--
-- TOC entry 225 (class 1259 OID 17883)
-- Name: request_statuses_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.request_statuses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.request_statuses_id_seq OWNER TO user1;

--
-- TOC entry 3576 (class 0 OID 0)
-- Dependencies: 225
-- Name: request_statuses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.request_statuses_id_seq OWNED BY public.request_statuses.id;


--
-- TOC entry 220 (class 1259 OID 17851)
-- Name: roles; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.roles OWNER TO user1;

--
-- TOC entry 219 (class 1259 OID 17850)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO user1;

--
-- TOC entry 3577 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 228 (class 1259 OID 17895)
-- Name: users; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.users (
    id integer NOT NULL,
    login public.d_login NOT NULL,
    password_hash public.d_password_hash NOT NULL,
    full_name public.d_full_name NOT NULL,
    role_id integer NOT NULL
);


ALTER TABLE public.users OWNER TO user1;

--
-- TOC entry 227 (class 1259 OID 17894)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO user1;

--
-- TOC entry 3578 (class 0 OID 0)
-- Dependencies: 227
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 3346 (class 2604 OID 17865)
-- Name: contact_groups id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_groups ALTER COLUMN id SET DEFAULT nextval('public.contact_groups_id_seq'::regclass);


--
-- TOC entry 3352 (class 2604 OID 17968)
-- Name: contact_requests id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_requests ALTER COLUMN id SET DEFAULT nextval('public.contact_requests_id_seq'::regclass);


--
-- TOC entry 3350 (class 2604 OID 17919)
-- Name: contacts id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contacts ALTER COLUMN id SET DEFAULT nextval('public.contacts_id_seq'::regclass);


--
-- TOC entry 3347 (class 2604 OID 17876)
-- Name: phone_types id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.phone_types ALTER COLUMN id SET DEFAULT nextval('public.phone_types_id_seq'::regclass);


--
-- TOC entry 3351 (class 2604 OID 17943)
-- Name: phones id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.phones ALTER COLUMN id SET DEFAULT nextval('public.phones_id_seq'::regclass);


--
-- TOC entry 3348 (class 2604 OID 17887)
-- Name: request_statuses id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.request_statuses ALTER COLUMN id SET DEFAULT nextval('public.request_statuses_id_seq'::regclass);


--
-- TOC entry 3345 (class 2604 OID 17854)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 3349 (class 2604 OID 17898)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 3552 (class 0 OID 17862)
-- Dependencies: 222
-- Data for Name: contact_groups; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.contact_groups (id, name) FROM stdin;
1	Семья
2	Друзья
3	Работа
4	Клиенты
5	Другое
\.


--
-- TOC entry 3564 (class 0 OID 17965)
-- Dependencies: 234
-- Data for Name: contact_requests; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.contact_requests (id, user_id, manager_id, admin_id, status_id, last_name, first_name, phone, group_id) FROM stdin;
1	73	5	\N	2	Павлов	Пётр	+79889454481	3
2	12	3	\N	4	Смирнов	Иван	+79903394441	3
3	106	10	1	3	Смирнов	Дмитрий	+79015479168	5
4	90	5	1	3	Петров	Кирилл	+79505200148	4
5	97	3	\N	2	Лебедев	Евгений	+79898557841	3
6	23	2	\N	2	Лебедев	Иван	+79727586237	2
7	55	7	1	3	Иванов	Иван	+79276303260	3
8	59	\N	\N	1	Лебедев	Максим	+79058964040	4
9	92	10	\N	4	Кузнецов	Иван	+79015830424	2
10	87	\N	\N	1	Соколов	Сергей	+79144398674	1
11	30	6	\N	4	Павлов	Пётр	+79548674344	3
12	26	8	\N	5	Волков	Дмитрий	+79881935435	3
13	101	5	1	3	Кузнецов	Андрей	+79504917837	5
14	91	8	1	3	Орлов	Михаил	+79424010655	1
15	33	4	\N	5	Егоров	Андрей	+79581073101	3
16	89	6	\N	5	Волков	Артём	+79956775834	1
17	82	4	\N	4	Егоров	Иван	+79615808995	1
18	107	4	1	3	Лебедев	Кирилл	+79885537691	2
19	65	2	1	3	Иванов	Олег	+79128562381	2
20	119	9	\N	2	Кузнецов	Роман	+79257169323	4
21	61	3	\N	4	Волков	Николай	+79925306109	4
22	18	\N	\N	1	Морозов	Антон	+79478229118	4
23	86	10	1	3	Смирнов	Андрей	+79658387787	3
24	44	5	\N	2	Орлов	Евгений	+79270403001	5
25	43	10	\N	2	Орлов	Сергей	+79269661140	3
26	66	5	\N	2	Петров	Иван	+79237092732	3
27	110	8	\N	5	Егоров	Антон	+79645449289	1
28	89	5	\N	5	Морозов	Иван	+79291057160	3
29	26	4	1	3	Новиков	Максим	+79152031451	1
30	87	2	1	3	Морозов	Николай	+79917079912	5
31	87	\N	\N	1	Сидоров	Максим	+79008218868	1
32	65	\N	\N	1	Сидоров	Дмитрий	+79086277686	2
33	23	3	\N	4	Петров	Дмитрий	+79646899657	1
34	33	\N	\N	1	Козлов	Дмитрий	+79305664134	5
35	12	\N	\N	1	Иванов	Иван	+79022441753	3
36	55	5	\N	4	Новиков	Максим	+79131299992	2
37	37	\N	\N	1	Новиков	Максим	+79269912741	5
38	45	8	\N	2	Петров	Антон	+79868518828	4
39	58	6	\N	5	Павлов	Дмитрий	+79043174262	2
40	29	4	\N	4	Кузнецов	Сергей	+79077664700	1
41	54	5	1	3	Иванов	Михаил	+79392126065	2
42	79	\N	\N	1	Волков	Алексей	+79565912464	3
43	66	3	1	3	Орлов	Алексей	+79797451566	4
44	81	2	1	3	Морозов	Пётр	+79317879521	4
45	85	\N	\N	1	Сидоров	Дмитрий	+79797243038	1
46	119	7	\N	4	Кузнецов	Николай	+79880012456	1
47	87	2	\N	4	Морозов	Евгений	+79586975358	5
48	61	2	\N	4	Лебедев	Михаил	+79393827326	3
49	101	\N	\N	1	Козлов	Антон	+79219702316	2
50	26	5	\N	5	Павлов	Андрей	+79231165056	5
51	113	5	\N	2	Смирнов	Андрей	+79816603478	2
52	47	9	\N	4	Смирнов	Артём	+79331152608	3
53	34	\N	\N	1	Попов	Сергей	+79890297476	2
54	81	7	1	3	Волков	Николай	+79415165744	3
55	62	10	\N	5	Орлов	Михаил	+79993427430	4
56	19	9	\N	2	Кузнецов	Артём	+79738149415	3
57	53	2	1	3	Новиков	Алексей	+79043116354	2
58	55	6	\N	2	Петров	Евгений	+79238169113	3
59	63	7	\N	4	Новиков	Роман	+79656389729	5
60	59	7	\N	5	Павлов	Иван	+79205207030	1
61	74	9	\N	4	Соколов	Роман	+79984466924	5
62	50	10	\N	2	Сидоров	Антон	+79694927395	2
63	28	4	\N	2	Морозов	Евгений	+79182694734	3
64	40	6	\N	4	Смирнов	Пётр	+79345334248	2
65	40	6	\N	4	Морозов	Николай	+79224639372	1
66	101	5	\N	4	Попов	Алексей	+79388265548	2
67	25	9	\N	2	Петров	Андрей	+79842788527	4
68	77	3	\N	2	Соколов	Николай	+79666834015	4
69	89	7	\N	4	Лебедев	Андрей	+79666260373	2
70	87	7	1	3	Лебедев	Сергей	+79694200806	4
71	65	9	1	3	Смирнов	Сергей	+79274997815	1
72	21	\N	\N	1	Соколов	Иван	+79203997695	2
73	89	\N	\N	1	Кузнецов	Михаил	+79985702434	4
74	54	3	\N	4	Сидоров	Михаил	+79786312566	4
75	118	\N	\N	1	Сидоров	Дмитрий	+79187081782	1
76	66	2	1	3	Морозов	Николай	+79672504028	4
77	38	\N	\N	1	Лебедев	Кирилл	+79180088125	3
78	118	6	\N	5	Лебедев	Сергей	+79742337481	5
79	30	5	\N	2	Соколов	Олег	+79782768957	2
80	111	6	\N	5	Волков	Иван	+79846697812	5
81	101	10	1	3	Кузнецов	Кирилл	+79076114096	4
82	95	10	\N	4	Новиков	Кирилл	+79363615020	4
83	70	\N	\N	1	Соколов	Олег	+79519391549	1
84	102	3	\N	5	Смирнов	Евгений	+79052639007	3
85	43	5	\N	5	Попов	Роман	+79886056589	3
86	100	2	\N	4	Смирнов	Михаил	+79491977243	1
87	80	7	\N	4	Орлов	Михаил	+79712203358	2
88	20	10	\N	4	Новиков	Евгений	+79024535562	2
89	83	\N	\N	1	Соколов	Антон	+79427358970	4
90	103	3	1	3	Орлов	Артём	+79158936939	1
91	77	\N	\N	1	Павлов	Пётр	+79464010408	3
92	63	2	\N	5	Лебедев	Роман	+79118523170	2
93	32	6	\N	2	Новиков	Андрей	+79335484135	3
94	96	3	1	3	Новиков	Дмитрий	+79816023792	1
95	41	\N	\N	1	Новиков	Кирилл	+79756854901	2
96	109	10	\N	5	Орлов	Дмитрий	+79057850292	2
97	73	\N	\N	1	Иванов	Максим	+79014314483	2
98	79	10	1	3	Павлов	Иван	+79098496742	4
99	18	\N	\N	1	Орлов	Николай	+79461123500	4
100	59	9	\N	4	Волков	Кирилл	+79548329713	1
101	11	2	1	5	Тество	Артем	+79001112233	2
\.


--
-- TOC entry 3560 (class 0 OID 17916)
-- Dependencies: 230
-- Data for Name: contacts; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.contacts (id, last_name, first_name, group_id, created_by) FROM stdin;
1	Морозов	Пётр	2	42
2	Морозов	Сергей	2	17
3	Лебедев	Николай	5	44
4	Волков	Роман	3	120
5	Смирнов	Антон	1	87
6	Морозов	Кирилл	1	56
7	Петров	Иван	3	104
8	Морозов	Роман	1	30
9	Соколов	Антон	5	116
10	Смирнов	Евгений	5	21
11	Соколов	Антон	4	117
12	Попов	Антон	3	101
13	Морозов	Иван	5	8
14	Орлов	Сергей	3	36
15	Волков	Артём	5	36
16	Павлов	Евгений	3	28
17	Сидоров	Сергей	3	46
18	Новиков	Андрей	3	64
19	Волков	Олег	3	93
20	Новиков	Артём	5	114
21	Попов	Николай	3	17
22	Павлов	Олег	4	90
23	Козлов	Андрей	3	30
24	Сидоров	Михаил	1	96
25	Петров	Дмитрий	1	117
26	Лебедев	Олег	1	93
27	Морозов	Артём	3	78
28	Орлов	Иван	5	89
29	Волков	Кирилл	1	116
30	Орлов	Антон	3	118
31	Петров	Пётр	5	44
32	Павлов	Антон	4	39
33	Соколов	Артём	3	18
34	Новиков	Иван	2	94
35	Петров	Максим	5	45
36	Новиков	Андрей	1	86
37	Смирнов	Евгений	3	105
38	Петров	Иван	3	87
39	Соколов	Антон	2	44
40	Кузнецов	Артём	5	36
41	Иванов	Михаил	3	20
42	Орлов	Николай	5	90
43	Козлов	Андрей	5	7
44	Сидоров	Сергей	5	54
45	Лебедев	Олег	1	9
46	Кузнецов	Антон	4	94
47	Орлов	Артём	1	80
48	Иванов	Олег	4	96
49	Козлов	Артём	4	21
50	Петров	Алексей	3	62
51	Соколов	Николай	1	86
52	Соколов	Антон	4	91
53	Козлов	Пётр	1	90
54	Петров	Артём	1	47
55	Петров	Олег	4	29
56	Сидоров	Кирилл	2	66
57	Козлов	Сергей	2	116
58	Козлов	Алексей	5	39
59	Козлов	Алексей	4	31
60	Соколов	Роман	4	106
61	Сидоров	Кирилл	3	46
62	Орлов	Дмитрий	3	63
63	Лебедев	Иван	2	80
64	Орлов	Антон	2	52
65	Павлов	Роман	3	13
66	Орлов	Дмитрий	2	98
67	Морозов	Кирилл	2	115
68	Волков	Максим	5	25
69	Морозов	Роман	3	92
70	Смирнов	Николай	3	29
71	Иванов	Кирилл	1	25
72	Петров	Иван	5	68
73	Соколов	Иван	2	54
74	Сидоров	Максим	3	81
75	Морозов	Олег	2	115
76	Кузнецов	Михаил	1	44
77	Сидоров	Иван	4	79
78	Новиков	Михаил	4	71
79	Козлов	Николай	4	111
80	Егоров	Николай	1	84
81	Орлов	Антон	5	77
82	Новиков	Артём	1	61
83	Павлов	Сергей	3	83
84	Орлов	Алексей	5	64
85	Петров	Антон	2	17
86	Морозов	Евгений	3	8
87	Кузнецов	Олег	2	29
88	Лебедев	Николай	5	52
89	Иванов	Дмитрий	2	45
90	Иванов	Артём	1	57
91	Петров	Пётр	2	103
92	Новиков	Николай	5	113
93	Иванов	Алексей	5	63
94	Новиков	Михаил	1	71
95	Соколов	Евгений	4	59
96	Соколов	Сергей	1	32
97	Лебедев	Пётр	2	97
98	Волков	Иван	2	108
99	Егоров	Николай	5	52
100	Орлов	Роман	1	1
101	Егоров	Сергей	4	101
102	Лебедев	Пётр	2	64
103	Павлов	Евгений	5	31
104	Орлов	Кирилл	1	79
105	Егоров	Дмитрий	4	7
106	Петров	Михаил	2	101
107	Иванов	Артём	2	2
108	Орлов	Андрей	3	84
109	Сидоров	Роман	3	42
110	Лебедев	Евгений	1	76
111	Смирнов	Евгений	5	31
112	Соколов	Алексей	4	33
113	Орлов	Евгений	4	55
114	Сидоров	Олег	3	23
115	Волков	Андрей	4	82
116	Иванов	Максим	5	92
117	Петров	Кирилл	5	41
118	Волков	Евгений	3	2
119	Иванов	Алексей	4	61
120	Лебедев	Пётр	4	93
121	Петров	Николай	5	44
122	Волков	Николай	4	74
123	Морозов	Евгений	5	8
124	Кузнецов	Алексей	5	101
125	Кузнецов	Иван	5	81
126	Орлов	Николай	2	42
127	Иванов	Артём	5	38
128	Волков	Андрей	5	13
129	Петров	Николай	4	34
130	Иванов	Евгений	4	68
131	Орлов	Олег	2	98
132	Попов	Максим	5	85
133	Волков	Пётр	3	93
134	Егоров	Иван	4	81
135	Морозов	Алексей	4	26
136	Егоров	Сергей	5	75
137	Сидоров	Алексей	3	17
138	Лебедев	Антон	4	28
139	Смирнов	Артём	4	86
140	Смирнов	Иван	1	67
141	Попов	Артём	1	82
142	Попов	Антон	5	70
143	Орлов	Николай	5	70
144	Сидоров	Дмитрий	5	105
145	Попов	Евгений	2	74
146	Козлов	Максим	3	42
147	Кузнецов	Пётр	1	21
148	Смирнов	Андрей	4	111
149	Петров	Максим	3	96
150	Волков	Андрей	5	105
153	Тество	Артем	2	11
\.


--
-- TOC entry 3554 (class 0 OID 17873)
-- Dependencies: 224
-- Data for Name: phone_types; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.phone_types (id, name) FROM stdin;
1	Мобильный
2	Рабочий
3	Домашний
\.


--
-- TOC entry 3562 (class 0 OID 17940)
-- Dependencies: 232
-- Data for Name: phones; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.phones (id, contact_id, phone_type_id, number) FROM stdin;
1	1	1	+79007082687
2	2	1	+79407933585
3	3	1	+79579947161
4	4	1	+79913985033
5	5	1	+79618319560
6	6	1	+79838770224
7	7	1	+79152367833
8	8	1	+79695739211
9	9	1	+79918886085
10	10	1	+79849297827
11	11	1	+79786577744
12	12	1	+79239112732
13	13	1	+79716489870
14	14	1	+79574784362
15	15	1	+79308860436
16	16	1	+79896765762
17	17	1	+79923835975
18	18	1	+79455798383
19	19	1	+79885647067
20	20	1	+79897773882
21	21	1	+79150833941
22	22	1	+79043336028
23	23	1	+79140787927
24	24	1	+79036090441
25	25	1	+79601557306
26	26	1	+79586366453
27	27	1	+79539847157
28	28	1	+79089246374
29	29	1	+79910610578
30	30	1	+79076225891
31	31	1	+79107664408
32	32	1	+79097853398
33	33	1	+79049828522
34	34	1	+79687543695
35	35	1	+79743917533
36	36	1	+79569131345
37	37	1	+79800910950
38	38	1	+79869972944
39	39	1	+79404994200
40	40	1	+79447515214
41	41	1	+79065711904
42	42	1	+79699886338
43	43	1	+79988151498
44	44	1	+79285943215
45	45	1	+79266368158
46	46	1	+79829459519
47	47	1	+79995361108
48	48	1	+79486446153
49	49	1	+79981912317
50	50	1	+79192034338
51	51	1	+79084176319
52	52	1	+79674960703
53	53	1	+79854490290
54	54	1	+79675249720
55	55	1	+79441135423
56	56	1	+79170826802
57	57	1	+79484528702
58	58	1	+79525278376
59	59	1	+79206062205
60	60	1	+79593947991
61	61	1	+79788808480
62	62	1	+79135780251
63	63	1	+79075444285
64	64	1	+79952901628
65	65	1	+79055375589
66	66	1	+79330418117
67	67	1	+79214696290
68	68	1	+79960527328
69	69	1	+79951525094
70	70	1	+79454780581
71	71	1	+79857919574
72	72	1	+79936146220
73	73	1	+79642219248
74	74	1	+79159823585
75	75	1	+79987245153
76	76	1	+79043310485
77	77	1	+79047814905
78	78	1	+79509150460
79	79	1	+79699485070
80	80	1	+79891652343
81	81	1	+79712075424
82	82	1	+79836808155
83	83	1	+79144311496
84	84	1	+79007408635
85	85	1	+79918638033
86	86	1	+79366355676
87	87	1	+79075840162
88	88	1	+79686799108
89	89	1	+79583559904
90	90	1	+79495364736
91	91	1	+79019483151
92	92	1	+79278914936
93	93	1	+79304260572
94	94	1	+79420761088
95	95	1	+79352403407
96	96	1	+79134245249
97	97	1	+79623795073
98	98	1	+79333604111
99	99	1	+79136830528
100	100	1	+79779560231
101	101	1	+79982990035
102	102	1	+79290565327
103	103	1	+79092646436
104	104	1	+79480223520
105	105	1	+79770041748
106	106	1	+79186690406
107	107	1	+79340214817
108	108	1	+79231013987
109	109	1	+79250895694
110	110	1	+79900712055
111	111	1	+79649976658
112	112	1	+79633451101
113	113	1	+79975227521
114	114	1	+79495322582
115	115	1	+79613370095
116	116	1	+79197120043
117	117	1	+79697991781
118	118	1	+79360097654
119	119	1	+79964842288
120	120	1	+79859019108
121	121	1	+79016512698
122	122	1	+79072070130
123	123	1	+79773269657
124	124	1	+79673594053
125	125	1	+79334886661
126	126	1	+79915736090
127	127	1	+79669535427
128	128	1	+79317118576
129	129	1	+79257670798
130	130	1	+79331226692
131	131	1	+79888144532
132	132	1	+79982201133
133	133	1	+79326047306
134	134	1	+79849085659
135	135	1	+79949466504
136	136	1	+79412369587
137	137	1	+79189246020
138	138	1	+79645571182
139	139	1	+79867243099
140	140	1	+79378720453
141	141	1	+79011647091
142	142	1	+79044086859
143	143	1	+79610837448
144	144	1	+79102384231
145	145	1	+79208810308
146	146	1	+79828385934
147	147	1	+79297494314
148	148	1	+79480493422
149	149	1	+79978972938
150	150	1	+79581232618
151	1	3	+79952056108
152	2	2	+79165004542
153	4	3	+79318967627
154	7	3	+79195836122
155	9	3	+79520655215
156	10	2	+79891591268
157	12	3	+79845007405
158	15	2	+79621424451
159	20	2	+79431365248
160	25	3	+79980013837
161	27	2	+79985979618
162	31	3	+79240172152
163	33	2	+79416731743
164	34	3	+79958615605
165	35	2	+79017415015
166	40	3	+79128383981
167	49	2	+79399982313
168	50	2	+79147139901
169	51	2	+79256776772
170	52	2	+79914216473
171	54	2	+79854186162
172	55	2	+79708886964
173	58	3	+79326784818
174	60	2	+79259194801
175	62	2	+79505392045
176	63	2	+79121846119
177	66	3	+79686645873
178	67	3	+79502326798
179	71	3	+79569018255
180	73	2	+79179549495
181	75	3	+79412872585
182	78	3	+79054207168
183	79	3	+79608770054
184	80	2	+79389957857
185	82	3	+79372273656
186	83	3	+79218900091
187	84	3	+79410604000
188	88	3	+79628494819
189	89	3	+79431775345
190	94	3	+79549105175
191	96	2	+79292616438
192	97	2	+79847202715
193	103	2	+79196173016
194	109	3	+79632353410
195	112	2	+79011810939
196	119	3	+79901548745
197	124	2	+79945840257
198	126	2	+79670187235
199	127	2	+79878805070
200	128	2	+79380540644
201	131	2	+79394160415
202	133	2	+79341562095
203	135	3	+79046228406
204	136	2	+79696942137
205	140	3	+79619532131
206	143	3	+79565047766
207	146	2	+79949095384
208	147	2	+79582052644
209	148	3	+79926544654
210	150	2	+79093931518
214	153	1	+79001112233
\.


--
-- TOC entry 3556 (class 0 OID 17884)
-- Dependencies: 226
-- Data for Name: request_statuses; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.request_statuses (id, name) FROM stdin;
1	Новая
2	Принята менеджером
3	Изменена администратором
4	Отклонена
5	Выполнена
\.


--
-- TOC entry 3550 (class 0 OID 17851)
-- Dependencies: 220
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.roles (id, name) FROM stdin;
1	Администратор
2	Менеджер
3	Пользователь
\.


--
-- TOC entry 3558 (class 0 OID 17895)
-- Dependencies: 228
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.users (id, login, password_hash, full_name, role_id) FROM stdin;
1	user1	a722c63db8ec8625af6cf71cb8c2d939	Петров Пётр	1
2	user2	c1572d05424d0ecb2a65ec6a82aeacbf	Сидоров Алексей	2
3	user3	3afc79b597f88a72528e864cf81856d2	Смирнов Дмитрий	2
4	user4	fc2921d9057ac44e549efaf0048b2512	Кузнецов Сергей	2
5	user5	d35f6fa9a79434bcd17f8049714ebfcb	Попов Андрей	2
6	user6	e9568c9ea43ab05188410a7cf85f9f5e	Лебедев Иван	2
7	user7	8c96c3884a827355aed2c0f744594a52	Козлов Пётр	2
8	user8	ccd3cd18225730c5edfc69f964b9d7b3	Иванов Алексей	2
9	user9	c28cce9cbd2daf76f10eb54478bb0454	Петров Дмитрий	2
10	user10	a3224611fd03510682690769d0195d66	Сидоров Сергей	2
11	user11	0102812fbd5f73aa18aa0bae2cd8f79f	Смирнов Андрей	3
12	user12	0bd0fe6372c64e09c4ae81e056a9dbda	Кузнецов Иван	3
13	user13	c868bff94e54b8eddbdbce22159c0299	Попов Пётр	3
14	user14	d1f38b569c772ebb8fa464e1a90c5a00	Лебедев Алексей	3
15	user15	b279786ec5a7ed00dbe4d3fe1516c121	Козлов Дмитрий	3
16	user16	66c99bf933f5e6bf3bf2052d66577ca8	Иванов Сергей	3
17	user17	6c2a5c9ead1d7d6ba86c8764d5cad395	Петров Андрей	3
18	user18	64152ab7368fc7ca6b3ef6b71e330b86	Сидоров Иван	3
19	user19	1f61b744f2c9e8f49ae4c4965f39963f	Смирнов Пётр	3
20	user20	90bfa11df19a9b9d429ccfa6997104df	Кузнецов Алексей	3
21	user21	5cddd1f7857fd4ab8095f676fcf88835	Попов Дмитрий	3
22	user22	b9974191c2e2806abb0ed0fe229ca0f6	Лебедев Сергей	3
23	user23	b9b09ad3b376b828898d171e1cc2e05b	Козлов Андрей	3
24	user24	87de23031d30a01efbb97ab885de862b	Иванов Иван	3
25	user25	41e4652a622b10077ff4c22717dc57fd	Петров Пётр	3
26	user26	ea8852d0353318fdf7c0fa2769fe2c35	Сидоров Алексей	3
27	user27	713fdc6c473ce5e66a6276686a3c745f	Смирнов Дмитрий	3
28	user28	421b66e92350b35dc2e8c67948b1eb74	Кузнецов Сергей	3
29	user29	6cf1cd514774dd611a9a07ff764f3324	Попов Андрей	3
30	user30	60d589174ca2b89351a41d90a8c9c2cf	Лебедев Иван	3
31	user31	d111fad6810cfa1a59069cebd3ad85c4	Козлов Пётр	3
32	user32	a0ec99b64a6cb5129ec685b0c49cca44	Иванов Алексей	3
33	user33	7a33c0fc3823abdb9ec8b761d8268c33	Петров Дмитрий	3
34	user34	9e8843837f5c8c0a1c8b4d662c3f17ed	Сидоров Сергей	3
35	user35	9c840fa2785637c170c854d2fd449569	Смирнов Андрей	3
36	user36	8906431425b6a2e55bf7805f09f3acf4	Кузнецов Иван	3
37	user37	3b2eb393f7753a761bbc94645e16fbe8	Попов Пётр	3
38	user38	985982a99954f66ad4f64a719b83f5bb	Лебедев Алексей	3
39	user39	4cfe645aadbf4dc06f93db8369ce7e4e	Козлов Дмитрий	3
40	user40	a2d974c9e262fe021854b6bc2f68f0e1	Иванов Сергей	3
41	user41	081c83bb29106f359a14c130c9c62037	Петров Андрей	3
42	user42	a1ee851405ed0cb0aaac4b981d392f85	Сидоров Иван	3
43	user43	48ffa8152062285137eb997803989d6e	Смирнов Пётр	3
44	user44	bb0c54f71b801c050d54cdfd0c0048aa	Кузнецов Алексей	3
45	user45	60e1d01d8141ebbc34fa875d60408b50	Попов Дмитрий	3
46	user46	4798f8bbc1b59a99929570bc86708d6e	Лебедев Сергей	3
47	user47	7b94cbbd016561fc0aaf6f2605dfaf0f	Козлов Андрей	3
48	user48	2ec9a8f824cb94b93221f784b64cebc1	Иванов Иван	3
49	user49	f1d2da0fc31c0241c64cadb055619fec	Петров Пётр	3
50	user50	1b5434e51613f5776d6d01401ae66810	Сидоров Алексей	3
51	user51	10cc7bfa2d305f548f7e776c347deb6e	Смирнов Дмитрий	3
52	user52	a847821be34f0845ef3bb5f8afd5a165	Кузнецов Сергей	3
53	user53	a8ee99169424396fcb39bbbe9157bef5	Попов Андрей	3
54	user54	43d4e703cb368581ed96a819d8c5b024	Лебедев Иван	3
55	user55	3d838624e9bec75f0e221d86de10bad1	Козлов Пётр	3
56	user56	2b542a9cfb7c9287fedc418c8ae344fe	Иванов Алексей	3
57	user57	f64ace1f62db8ee736750baaa35eb548	Петров Дмитрий	3
58	user58	12910b0e7dd5462919c3c44b9c0ee921	Сидоров Сергей	3
59	user59	da713d2d60c1d0e62b360cfe2a3b0dfd	Смирнов Андрей	3
60	user60	11c297a8a5c00c347cf25578ca05be98	Кузнецов Иван	3
61	user61	4c35173f361a00720281f6696d5497d2	Попов Пётр	3
62	user62	e463a41747235d08983c4b1a02ef3f97	Лебедев Алексей	3
63	user63	dbfd193d95963b97b5bdef8e0813f150	Козлов Дмитрий	3
64	user64	7bdfb4abf690d9e0d300a41e0368cb1a	Иванов Сергей	3
65	user65	776efe1a5250f1457ef42eefe2e4207f	Петров Андрей	3
66	user66	67f361b7b9a8f2c3a47de5155a63c438	Сидоров Иван	3
67	user67	29577c75948122f845a0040074fbcc9c	Смирнов Пётр	3
68	user68	74036eca6fda0e059caa2270fb606976	Кузнецов Алексей	3
69	user69	2914bb1c972f10b0c791d0850402e30e	Попов Дмитрий	3
70	user70	4aee7ac302b5286c38e5612a1943984b	Лебедев Сергей	3
71	user71	edf21996c5d3f610253200c788212fa5	Козлов Андрей	3
72	user72	4694255d912986dc6e868f83e38d5f7f	Иванов Иван	3
73	user73	40fffb0221cc19631c0f5595c306edc1	Петров Пётр	3
74	user74	75e66dbf7aff26079fca4a85e12bd460	Сидоров Алексей	3
75	user75	2739409ff90bec6063450b8943c195bf	Смирнов Дмитрий	3
76	user76	9bfac160f5a78d0c98ac6b49b7df5ca0	Кузнецов Сергей	3
77	user77	c5373b97ce792ac4ebf359aed34ac6e4	Попов Андрей	3
78	user78	6259e999af863247da72a6562ff934ea	Лебедев Иван	3
79	user79	9eb90e2ed25221038f37acea264eb936	Козлов Пётр	3
80	user80	7cb4cb209f8935f7f56edc512e856c4d	Иванов Алексей	3
81	user81	ec4ce41f9f8a3ffd44301a28497690c2	Петров Дмитрий	3
82	user82	3bb611dda82099012eddf93eb1158871	Сидоров Сергей	3
83	user83	171cb788f52566855ef67b692516aba0	Смирнов Андрей	3
84	user84	e7f796bba6efd546a596f472017b0dd7	Кузнецов Иван	3
85	user85	df57acf23be491578114670286c8cf25	Попов Пётр	3
86	user86	9a0ee4c07fcd7f8633493711dd946075	Лебедев Алексей	3
87	user87	56cc57953404180625954792cbec6213	Козлов Дмитрий	3
88	user88	8f0bef6385de606f62b2e8a625597eda	Иванов Сергей	3
89	user89	9b325d6546cb626e3cf0631f750e9164	Петров Андрей	3
90	user90	9d4bfaf9283e6f2da337775805412cc6	Сидоров Иван	3
91	user91	6514168770a1c8206313e382a35cdafe	Смирнов Пётр	3
92	user92	1253d878dbbaf2190f5cbb00db1e47c8	Кузнецов Алексей	3
93	user93	55134ed01c35b7c987a0c88045c57b9a	Попов Дмитрий	3
94	user94	e42cd804c0043728ae099eb793555a0f	Лебедев Сергей	3
95	user95	52cd5eda6d9e928ed2e6c65ef2bf1112	Козлов Андрей	3
96	user96	27eabd1ded28f060fff0a374e5fa5624	Иванов Иван	3
97	user97	228cc33f0153287add65b6041e56a0c0	Петров Пётр	3
98	user98	cf8f54347eea1c76e44614536ef74e04	Сидоров Алексей	3
99	user99	0c4f5f8fd16ab0b20a152fab22c3c11c	Смирнов Дмитрий	3
100	user100	2a6fbe6b80bfb6de039833b273c51851	Кузнецов Сергей	3
101	user101	8be94dd00b806f02ba760b745f7294eb	Попов Андрей	3
102	user102	6c98e7728a280119f72066616bfa0412	Лебедев Иван	3
103	user103	9a0817112e6587400174d358f5faf323	Козлов Пётр	3
104	user104	15b1aac8de09b5902c29a657dbeb2d63	Иванов Алексей	3
105	user105	8dca389c3b25d79a9f2252ab5e48a6fe	Петров Дмитрий	3
106	user106	287f5d7618e8a91c939f8941901f23fc	Сидоров Сергей	3
107	user107	1c081c05d1ef0a094031f5dad9982113	Смирнов Андрей	3
108	user108	4f80b4ee866cf723eddfac1db1acac3f	Кузнецов Иван	3
109	user109	98e8d76bfd13a182300ade652cd73028	Попов Пётр	3
110	user110	48de6d60166d36af8a3803fc67893c77	Лебедев Алексей	3
111	user111	d2feb20b125b5376aef0ead76092738b	Козлов Дмитрий	3
112	user112	02af9113f12b3d2f63f4f4c65e54c313	Иванов Сергей	3
113	user113	9f75046803423353b1683f0c16bdf741	Петров Андрей	3
114	user114	a161173f92018c8f41a00b810d87009f	Сидоров Иван	3
115	user115	ddc3069ba9aa67a8d24e7722fd52e2ad	Смирнов Пётр	3
116	user116	4628db7ec16c332e5e0f7de78225cc06	Кузнецов Алексей	3
117	user117	107ef451edac7240419c4408f1af3dab	Попов Дмитрий	3
118	user118	b8082b10e5d12a19806464ac3dd0ebdf	Лебедев Сергей	3
119	user119	e1b1c6d7d553317f863955521ef2e05f	Козлов Андрей	3
120	user120	6160d7b839813c22bbd050f82abc2897	Иванов Иван	3
\.


--
-- TOC entry 3579 (class 0 OID 0)
-- Dependencies: 221
-- Name: contact_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.contact_groups_id_seq', 5, true);


--
-- TOC entry 3580 (class 0 OID 0)
-- Dependencies: 233
-- Name: contact_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.contact_requests_id_seq', 101, true);


--
-- TOC entry 3581 (class 0 OID 0)
-- Dependencies: 229
-- Name: contacts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.contacts_id_seq', 153, true);


--
-- TOC entry 3582 (class 0 OID 0)
-- Dependencies: 223
-- Name: phone_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.phone_types_id_seq', 3, true);


--
-- TOC entry 3583 (class 0 OID 0)
-- Dependencies: 231
-- Name: phones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.phones_id_seq', 214, true);


--
-- TOC entry 3584 (class 0 OID 0)
-- Dependencies: 225
-- Name: request_statuses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.request_statuses_id_seq', 5, true);


--
-- TOC entry 3585 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.roles_id_seq', 3, true);


--
-- TOC entry 3586 (class 0 OID 0)
-- Dependencies: 227
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.users_id_seq', 121, true);


--
-- TOC entry 3359 (class 2606 OID 17871)
-- Name: contact_groups contact_groups_name_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_groups
    ADD CONSTRAINT contact_groups_name_key UNIQUE (name);


--
-- TOC entry 3361 (class 2606 OID 17869)
-- Name: contact_groups contact_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_groups
    ADD CONSTRAINT contact_groups_pkey PRIMARY KEY (id);


--
-- TOC entry 3383 (class 2606 OID 17980)
-- Name: contact_requests contact_requests_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_requests
    ADD CONSTRAINT contact_requests_pkey PRIMARY KEY (id);


--
-- TOC entry 3375 (class 2606 OID 17928)
-- Name: contacts contacts_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT contacts_pkey PRIMARY KEY (id);


--
-- TOC entry 3363 (class 2606 OID 17882)
-- Name: phone_types phone_types_name_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.phone_types
    ADD CONSTRAINT phone_types_name_key UNIQUE (name);


--
-- TOC entry 3365 (class 2606 OID 17880)
-- Name: phone_types phone_types_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.phone_types
    ADD CONSTRAINT phone_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3379 (class 2606 OID 17951)
-- Name: phones phones_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.phones
    ADD CONSTRAINT phones_pkey PRIMARY KEY (id);


--
-- TOC entry 3367 (class 2606 OID 17893)
-- Name: request_statuses request_statuses_name_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.request_statuses
    ADD CONSTRAINT request_statuses_name_key UNIQUE (name);


--
-- TOC entry 3369 (class 2606 OID 17891)
-- Name: request_statuses request_statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.request_statuses
    ADD CONSTRAINT request_statuses_pkey PRIMARY KEY (id);


--
-- TOC entry 3355 (class 2606 OID 17860)
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- TOC entry 3357 (class 2606 OID 17858)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 3381 (class 2606 OID 17953)
-- Name: phones uq_phones_contact_number; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.phones
    ADD CONSTRAINT uq_phones_contact_number UNIQUE (contact_id, number);


--
-- TOC entry 3371 (class 2606 OID 17909)
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- TOC entry 3373 (class 2606 OID 17907)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 3376 (class 1259 OID 18006)
-- Name: idx_contacts_name; Type: INDEX; Schema: public; Owner: user1
--

CREATE INDEX idx_contacts_name ON public.contacts USING btree (last_name, first_name);


--
-- TOC entry 3377 (class 1259 OID 18007)
-- Name: idx_phones_number; Type: INDEX; Schema: public; Owner: user1
--

CREATE INDEX idx_phones_number ON public.phones USING btree (number);


--
-- TOC entry 3395 (class 2620 OID 18010)
-- Name: contact_groups trg_contact_groups_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_contact_groups_id BEFORE UPDATE ON public.contact_groups FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('id');


--
-- TOC entry 3401 (class 2620 OID 18016)
-- Name: contact_requests trg_contact_requests_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_contact_requests_id BEFORE UPDATE ON public.contact_requests FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('id');


--
-- TOC entry 3399 (class 2620 OID 18014)
-- Name: contacts trg_contacts_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_contacts_id BEFORE UPDATE ON public.contacts FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('id');


--
-- TOC entry 3396 (class 2620 OID 18011)
-- Name: phone_types trg_phone_types_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_phone_types_id BEFORE UPDATE ON public.phone_types FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('id');


--
-- TOC entry 3400 (class 2620 OID 18015)
-- Name: phones trg_phones_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_phones_id BEFORE UPDATE ON public.phones FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('id');


--
-- TOC entry 3397 (class 2620 OID 18012)
-- Name: request_statuses trg_request_statuses_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_request_statuses_id BEFORE UPDATE ON public.request_statuses FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('id');


--
-- TOC entry 3394 (class 2620 OID 18009)
-- Name: roles trg_roles_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_roles_id BEFORE UPDATE ON public.roles FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('id');


--
-- TOC entry 3398 (class 2620 OID 18013)
-- Name: users trg_users_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_users_id BEFORE UPDATE ON public.users FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('id');


--
-- TOC entry 3389 (class 2606 OID 17991)
-- Name: contact_requests contact_requests_admin_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_requests
    ADD CONSTRAINT contact_requests_admin_id_fkey FOREIGN KEY (admin_id) REFERENCES public.users(id);


--
-- TOC entry 3390 (class 2606 OID 18001)
-- Name: contact_requests contact_requests_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_requests
    ADD CONSTRAINT contact_requests_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.contact_groups(id);


--
-- TOC entry 3391 (class 2606 OID 17986)
-- Name: contact_requests contact_requests_manager_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_requests
    ADD CONSTRAINT contact_requests_manager_id_fkey FOREIGN KEY (manager_id) REFERENCES public.users(id);


--
-- TOC entry 3392 (class 2606 OID 17996)
-- Name: contact_requests contact_requests_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_requests
    ADD CONSTRAINT contact_requests_status_id_fkey FOREIGN KEY (status_id) REFERENCES public.request_statuses(id);


--
-- TOC entry 3393 (class 2606 OID 17981)
-- Name: contact_requests contact_requests_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contact_requests
    ADD CONSTRAINT contact_requests_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 3385 (class 2606 OID 17934)
-- Name: contacts contacts_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT contacts_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id);


--
-- TOC entry 3386 (class 2606 OID 17929)
-- Name: contacts contacts_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT contacts_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.contact_groups(id);


--
-- TOC entry 3387 (class 2606 OID 17954)
-- Name: phones phones_contact_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.phones
    ADD CONSTRAINT phones_contact_id_fkey FOREIGN KEY (contact_id) REFERENCES public.contacts(id) ON DELETE CASCADE;


--
-- TOC entry 3388 (class 2606 OID 17959)
-- Name: phones phones_phone_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.phones
    ADD CONSTRAINT phones_phone_type_id_fkey FOREIGN KEY (phone_type_id) REFERENCES public.phone_types(id);


--
-- TOC entry 3384 (class 2606 OID 17910)
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id);


-- Completed on 2026-11-02 14:27:18

--
-- PostgreSQL database dump complete
--

\unrestrict 6RiQFMyj9041RErm8kYd2O2UAF4vnguCGJIkTdy52MF7pXKnQcsLrc8SPpt6SSD

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict 4zRaEGhzhA8HUSNEisC0YgW0MXXMRb2LDuL2RUmJzY6Q0l1NRbqdwMK29wdVIV7

-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-11-02 14:27:18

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

-- Completed on 2026-11-02 14:27:18

--
-- PostgreSQL database dump complete
--

\unrestrict 4zRaEGhzhA8HUSNEisC0YgW0MXXMRb2LDuL2RUmJzY6Q0l1NRbqdwMK29wdVIV7

--
-- Database "task_planner," dump
--

--
-- PostgreSQL database dump
--

\restrict doDD20F9g1BvPRjL3KRZmjyAjLPhDdPm1hyCwb5XyvyT8JeAZguvCP8P87tAwvV

-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.4

-- Started on 2026-11-02 14:27:18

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

--
-- TOC entry 3545 (class 1262 OID 17481)
-- Name: task_planner,; Type: DATABASE; Schema: -; Owner: user1
--

CREATE DATABASE "task_planner," WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE "task_planner," OWNER TO user1;

\unrestrict doDD20F9g1BvPRjL3KRZmjyAjLPhDdPm1hyCwb5XyvyT8JeAZguvCP8P87tAwvV
\encoding SQL_ASCII
\connect -reuse-previous=on "dbname='task_planner,'"
\restrict doDD20F9g1BvPRjL3KRZmjyAjLPhDdPm1hyCwb5XyvyT8JeAZguvCP8P87tAwvV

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

--
-- TOC entry 233 (class 1255 OID 26417)
-- Name: prevent_id_change(); Type: FUNCTION; Schema: public; Owner: user1
--

CREATE FUNCTION public.prevent_id_change() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF to_jsonb(NEW)->>TG_ARGV[0] IS DISTINCT FROM to_jsonb(OLD)->>TG_ARGV[0] THEN
        RAISE EXCEPTION 'Изменение идентификатора (%) запрещено', TG_ARGV[0];
    END IF;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.prevent_id_change() OWNER TO user1;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 26278)
-- Name: categories; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.categories (
    category_id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.categories OWNER TO user1;

--
-- TOC entry 221 (class 1259 OID 26277)
-- Name: categories_category_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.categories_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_category_id_seq OWNER TO user1;

--
-- TOC entry 3546 (class 0 OID 0)
-- Dependencies: 221
-- Name: categories_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.categories_category_id_seq OWNED BY public.categories.category_id;


--
-- TOC entry 224 (class 1259 OID 26289)
-- Name: priorities; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.priorities (
    priority_id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.priorities OWNER TO user1;

--
-- TOC entry 223 (class 1259 OID 26288)
-- Name: priorities_priority_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.priorities_priority_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.priorities_priority_id_seq OWNER TO user1;

--
-- TOC entry 3547 (class 0 OID 0)
-- Dependencies: 223
-- Name: priorities_priority_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.priorities_priority_id_seq OWNED BY public.priorities.priority_id;


--
-- TOC entry 220 (class 1259 OID 26267)
-- Name: roles; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.roles (
    role_id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.roles OWNER TO user1;

--
-- TOC entry 219 (class 1259 OID 26266)
-- Name: roles_role_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.roles_role_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_role_id_seq OWNER TO user1;

--
-- TOC entry 3548 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.roles_role_id_seq OWNED BY public.roles.role_id;


--
-- TOC entry 226 (class 1259 OID 26300)
-- Name: statuses; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.statuses (
    status_id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.statuses OWNER TO user1;

--
-- TOC entry 225 (class 1259 OID 26299)
-- Name: statuses_status_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.statuses_status_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.statuses_status_id_seq OWNER TO user1;

--
-- TOC entry 3549 (class 0 OID 0)
-- Dependencies: 225
-- Name: statuses_status_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.statuses_status_id_seq OWNED BY public.statuses.status_id;


--
-- TOC entry 232 (class 1259 OID 26377)
-- Name: task_history; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.task_history (
    history_id integer NOT NULL,
    user_id integer NOT NULL,
    task_id integer NOT NULL,
    old_status_id integer,
    new_status_id integer NOT NULL,
    changed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_history_status CHECK ((old_status_id IS DISTINCT FROM new_status_id))
);


ALTER TABLE public.task_history OWNER TO user1;

--
-- TOC entry 231 (class 1259 OID 26376)
-- Name: task_history_history_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.task_history_history_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.task_history_history_id_seq OWNER TO user1;

--
-- TOC entry 3550 (class 0 OID 0)
-- Dependencies: 231
-- Name: task_history_history_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.task_history_history_id_seq OWNED BY public.task_history.history_id;


--
-- TOC entry 230 (class 1259 OID 26335)
-- Name: tasks; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.tasks (
    task_id integer NOT NULL,
    title character varying(100) NOT NULL,
    description character varying(500),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    due_date date,
    author_id integer NOT NULL,
    manager_id integer,
    category_id integer NOT NULL,
    priority_id integer NOT NULL,
    status_id integer NOT NULL,
    CONSTRAINT chk_tasks_due CHECK (((due_date IS NULL) OR (due_date >= (created_at)::date))),
    CONSTRAINT chk_tasks_title CHECK ((char_length(TRIM(BOTH FROM title)) > 0))
);


ALTER TABLE public.tasks OWNER TO user1;

--
-- TOC entry 229 (class 1259 OID 26334)
-- Name: tasks_task_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.tasks_task_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tasks_task_id_seq OWNER TO user1;

--
-- TOC entry 3551 (class 0 OID 0)
-- Dependencies: 229
-- Name: tasks_task_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.tasks_task_id_seq OWNED BY public.tasks.task_id;


--
-- TOC entry 228 (class 1259 OID 26311)
-- Name: users; Type: TABLE; Schema: public; Owner: user1
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    login character varying(50) NOT NULL,
    password_hash character varying(255) NOT NULL,
    full_name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    role_id integer NOT NULL,
    CONSTRAINT chk_users_email CHECK (((email)::text ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'::text)),
    CONSTRAINT chk_users_fullname CHECK ((char_length(TRIM(BOTH FROM full_name)) > 0)),
    CONSTRAINT chk_users_login CHECK ((char_length(TRIM(BOTH FROM login)) >= 3)),
    CONSTRAINT chk_users_password CHECK ((char_length((password_hash)::text) >= 8))
);


ALTER TABLE public.users OWNER TO user1;

--
-- TOC entry 227 (class 1259 OID 26310)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: user1
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO user1;

--
-- TOC entry 3552 (class 0 OID 0)
-- Dependencies: 227
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: user1
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 3321 (class 2604 OID 26281)
-- Name: categories category_id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.categories ALTER COLUMN category_id SET DEFAULT nextval('public.categories_category_id_seq'::regclass);


--
-- TOC entry 3322 (class 2604 OID 26292)
-- Name: priorities priority_id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.priorities ALTER COLUMN priority_id SET DEFAULT nextval('public.priorities_priority_id_seq'::regclass);


--
-- TOC entry 3320 (class 2604 OID 26270)
-- Name: roles role_id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.roles ALTER COLUMN role_id SET DEFAULT nextval('public.roles_role_id_seq'::regclass);


--
-- TOC entry 3323 (class 2604 OID 26303)
-- Name: statuses status_id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.statuses ALTER COLUMN status_id SET DEFAULT nextval('public.statuses_status_id_seq'::regclass);


--
-- TOC entry 3327 (class 2604 OID 26380)
-- Name: task_history history_id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.task_history ALTER COLUMN history_id SET DEFAULT nextval('public.task_history_history_id_seq'::regclass);


--
-- TOC entry 3325 (class 2604 OID 26338)
-- Name: tasks task_id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.tasks ALTER COLUMN task_id SET DEFAULT nextval('public.tasks_task_id_seq'::regclass);


--
-- TOC entry 3324 (class 2604 OID 26314)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 3529 (class 0 OID 26278)
-- Dependencies: 222
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.categories (category_id, name) FROM stdin;
1	Работа
2	Учёба
3	Дом
4	Личное
5	Здоровье
6	Финансы
\.


--
-- TOC entry 3531 (class 0 OID 26289)
-- Dependencies: 224
-- Data for Name: priorities; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.priorities (priority_id, name) FROM stdin;
1	Низкий
2	Средний
3	Высокий
\.


--
-- TOC entry 3527 (class 0 OID 26267)
-- Dependencies: 220
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.roles (role_id, name) FROM stdin;
1	Администратор
2	Менеджер
3	Пользователь
\.


--
-- TOC entry 3533 (class 0 OID 26300)
-- Dependencies: 226
-- Data for Name: statuses; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.statuses (status_id, name) FROM stdin;
1	Новая
2	Принята
3	В работе
4	Выполнена
5	Отменена
\.


--
-- TOC entry 3539 (class 0 OID 26377)
-- Dependencies: 232
-- Data for Name: task_history; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.task_history (history_id, user_id, task_id, old_status_id, new_status_id, changed_at) FROM stdin;
1	2	2	1	3	2026-10-11 18:55:29.865009
2	2	4	1	5	2026-10-15 02:16:28.943477
3	9	5	1	4	2026-10-06 21:30:01.426588
4	5	7	1	4	2026-10-09 14:29:03.279899
5	9	8	1	3	2026-10-12 05:05:48.778862
6	10	9	1	4	2026-10-10 02:09:19.68929
7	4	10	1	2	2026-10-17 02:56:24.145962
8	10	12	1	2	2026-10-20 01:59:21.77697
9	9	13	1	3	2026-10-06 22:21:12.776426
10	4	15	1	4	2026-11-02 08:14:20.151773
11	8	16	1	5	2026-10-27 16:20:03.368739
12	10	18	1	2	2026-10-04 23:22:48.790075
13	6	19	1	3	2026-11-01 21:47:29.468346
14	4	20	1	3	2026-10-28 00:23:13.398225
15	2	23	1	5	2026-10-15 07:08:04.530944
16	9	24	1	3	2026-10-08 04:16:10.060636
17	9	26	1	2	2026-10-29 13:35:19.380049
18	7	27	1	2	2026-10-13 18:42:59.138289
19	4	29	1	2	2026-10-14 17:49:36.391398
20	5	30	1	3	2026-10-10 01:41:17.546592
21	3	31	1	3	2026-10-13 12:54:36.461577
22	9	32	1	4	2026-10-08 12:27:50.469444
23	5	33	1	3	2026-10-20 09:28:34.875329
24	3	34	1	3	2026-11-02 07:42:42.274836
25	10	36	1	2	2026-10-30 05:27:25.48953
26	10	37	1	2	2026-10-03 13:06:25.704789
27	5	38	1	3	2026-10-21 03:39:45.640704
28	4	39	1	3	2026-10-04 20:25:18.536916
29	4	41	1	5	2026-10-19 17:09:30.259421
30	3	42	1	5	2026-10-31 16:43:29.171038
31	7	43	1	2	2026-10-27 16:19:15.217171
32	7	44	1	4	2026-10-30 19:54:14.175653
33	6	45	1	4	2026-10-18 12:25:30.695729
34	4	47	1	4	2026-10-09 16:15:20.299101
35	10	48	1	3	2026-10-23 01:11:51.300021
36	7	49	1	2	2026-10-28 07:01:40.86891
37	2	51	1	4	2026-10-13 15:09:40.002558
38	7	52	1	5	2026-10-10 15:31:20.374095
39	10	53	1	5	2026-10-08 13:13:00.891986
40	9	54	1	4	2026-10-23 07:04:54.331064
41	10	55	1	4	2026-10-24 19:49:59.005084
42	10	56	1	4	2026-10-31 01:30:03.389871
43	10	57	1	3	2026-10-31 06:16:54.562534
44	2	58	1	4	2026-10-24 20:32:55.215847
45	7	59	1	5	2026-10-15 03:20:29.437913
46	8	60	1	3	2026-10-06 20:33:23.103943
47	5	61	1	5	2026-10-06 20:46:01.643237
48	9	62	1	2	2026-10-26 17:43:13.082959
49	8	63	1	3	2026-10-10 19:19:11.184419
50	2	64	1	5	2026-10-15 10:11:04.203956
51	6	65	1	3	2026-10-12 05:24:09.116314
52	8	66	1	3	2026-10-29 08:31:36.381699
53	10	67	1	3	2026-10-17 03:00:38.720173
54	3	70	1	5	2026-10-20 10:47:53.998718
55	3	71	1	2	2026-10-23 01:30:28.261648
56	3	73	1	5	2026-10-12 17:43:03.874451
57	2	74	1	4	2026-10-17 18:44:18.67917
58	2	75	1	5	2026-10-31 14:01:29.986105
59	9	76	1	2	2026-10-18 13:56:14.92482
60	10	77	1	2	2026-10-21 09:36:40.786939
61	8	78	1	4	2026-10-10 05:25:06.81216
62	10	79	1	2	2026-10-07 21:45:43.03484
63	5	80	1	2	2026-11-02 00:42:49.153436
64	8	81	1	4	2026-10-04 23:12:57.151882
65	9	82	1	3	2026-10-25 11:29:40.317674
66	4	83	1	4	2026-10-03 19:25:03.399355
67	5	84	1	2	2026-10-21 04:27:56.092329
68	6	85	1	5	2026-10-29 20:35:07.525845
69	7	86	1	4	2026-10-17 06:02:39.042453
70	5	87	1	2	2026-10-31 16:56:44.596861
71	8	88	1	4	2026-10-11 07:21:36.192288
72	10	89	1	4	2026-10-13 20:39:38.019396
73	4	90	1	3	2026-10-16 12:16:15.426617
74	3	91	1	5	2026-10-03 17:06:22.057857
75	3	92	1	2	2026-10-07 16:19:46.057401
76	10	93	1	3	2026-10-28 06:21:46.465727
77	3	94	1	2	2026-11-01 21:39:11.271535
78	6	95	1	3	2026-10-09 10:56:29.484803
79	4	96	1	3	2026-10-13 06:47:41.139848
80	6	97	1	5	2026-10-03 13:30:44.581643
81	4	101	1	2	2026-10-07 16:48:02.873717
82	4	102	1	2	2026-11-01 17:43:21.062053
83	4	103	1	2	2026-10-23 02:23:47.479447
84	10	104	1	5	2026-10-26 23:54:56.931544
85	2	105	1	4	2026-10-11 23:56:54.519725
86	9	106	1	4	2026-10-15 21:39:30.643287
87	10	107	1	3	2026-10-13 17:21:06.85728
88	7	109	1	2	2026-10-22 14:08:42.619134
89	5	110	1	5	2026-10-11 16:51:11.060131
90	2	111	1	5	2026-10-18 21:23:44.761696
91	6	112	1	3	2026-10-13 02:45:59.456312
92	7	113	1	4	2026-10-20 11:51:42.107791
93	10	114	1	2	2026-10-19 13:43:31.682908
94	10	115	1	5	2026-10-17 19:31:30.078367
95	8	116	1	3	2026-10-11 10:49:35.878762
96	3	117	1	5	2026-10-08 14:33:22.623179
97	4	118	1	3	2026-10-05 01:01:40.78478
98	7	119	1	3	2026-10-11 00:35:55.230416
99	6	120	1	2	2026-10-21 04:47:02.84482
100	5	121	1	4	2026-10-07 01:01:52.971754
101	2	122	1	5	2026-10-14 21:55:48.897874
102	9	124	1	2	2026-10-16 17:07:25.295612
103	9	125	1	2	2026-11-01 00:47:12.340229
104	3	126	1	2	2026-10-08 15:37:47.431254
105	9	127	1	5	2026-10-27 10:07:00.241448
106	7	128	1	5	2026-10-07 10:22:34.227692
107	8	130	1	3	2026-10-28 03:14:03.71715
108	3	131	1	5	2026-10-28 05:26:08.130291
109	5	132	1	3	2026-10-30 10:06:07.489187
110	2	134	1	3	2026-10-11 20:39:08.063482
111	2	135	1	5	2026-10-21 03:12:28.555037
112	2	136	1	4	2026-10-28 13:41:54.887026
113	2	137	1	2	2026-10-10 07:58:10.962069
114	5	138	1	3	2026-10-08 13:10:00.402519
115	8	139	1	5	2026-10-06 02:54:03.866499
116	7	140	1	2	2026-10-26 17:39:07.454713
117	2	141	1	2	2026-10-17 01:16:53.005497
118	2	142	1	5	2026-10-23 07:48:47.439485
119	3	143	1	2	2026-10-31 03:38:04.629518
120	3	145	1	5	2026-10-16 03:32:13.154291
121	9	147	1	3	2026-10-28 08:07:00.067207
122	2	149	1	2	2026-10-03 11:02:46.180462
123	6	150	1	3	2026-11-01 12:39:36.016153
127	67	154	\N	1	2026-11-02 09:18:29.131531
\.


--
-- TOC entry 3537 (class 0 OID 26335)
-- Dependencies: 230
-- Data for Name: tasks; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.tasks (task_id, title, description, created_at, due_date, author_id, manager_id, category_id, priority_id, status_id) FROM stdin;
1	Задача №1	Описание задачи №1	2026-10-18 09:22:02.009856	2026-11-01	22	\N	5	1	1
2	Задача №2	Описание задачи №2	2026-10-11 17:55:29.865009	2026-11-08	74	2	1	1	3
3	Задача №3	Описание задачи №3	2026-10-18 19:38:17.821804	2026-11-05	99	\N	6	2	1
4	Задача №4	Описание задачи №4	2026-10-15 01:16:28.943477	2026-11-14	106	2	3	3	5
5	Задача №5	Описание задачи №5	2026-10-06 20:30:01.426588	2026-10-30	59	9	2	2	4
6	Задача №6	Описание задачи №6	2026-10-13 22:07:30.821435	2026-11-02	17	\N	6	2	1
7	Задача №7	Описание задачи №7	2026-10-09 13:29:03.279899	2026-11-08	14	5	1	2	4
8	Задача №8	Описание задачи №8	2026-10-12 04:05:48.778862	2026-10-15	11	9	1	1	3
9	Задача №9	Описание задачи №9	2026-10-10 01:09:19.68929	2026-10-11	60	10	3	3	4
10	Задача №10	Описание задачи №10	2026-10-17 01:56:24.145962	2026-10-22	93	4	4	2	2
11	Задача №11	Описание задачи №11	2026-10-12 19:27:26.173322	2026-10-15	114	\N	1	3	1
12	Задача №12	Описание задачи №12	2026-10-20 00:59:21.77697	2026-11-14	98	10	6	2	2
13	Задача №13	Описание задачи №13	2026-10-06 21:21:12.776426	2026-10-28	48	9	6	2	3
14	Задача №14	Описание задачи №14	2026-10-29 00:22:08.138575	2026-11-18	52	\N	3	3	1
15	Задача №15	Описание задачи №15	2026-11-02 07:14:20.151773	2026-12-01	20	4	1	1	4
16	Задача №16	Описание задачи №16	2026-10-27 15:20:03.368739	2026-11-19	60	8	4	2	5
17	Задача №17	Описание задачи №17	2026-10-10 18:18:54.326325	2026-10-13	81	\N	1	3	1
18	Задача №18	Описание задачи №18	2026-10-04 22:22:48.790075	2026-10-28	34	10	1	3	2
19	Задача №19	Описание задачи №19	2026-11-01 20:47:29.468346	2026-11-05	97	6	2	2	3
20	Задача №20	Описание задачи №20	2026-10-27 23:23:13.398225	2026-11-18	67	4	3	2	3
21	Задача №21	Описание задачи №21	2026-10-16 01:28:56.353524	2026-11-06	12	\N	5	1	1
22	Задача №22	Описание задачи №22	2026-10-12 16:42:25.092799	2026-10-30	26	\N	1	1	1
23	Задача №23	Описание задачи №23	2026-10-15 06:08:04.530944	2026-11-05	54	2	1	1	5
24	Задача №24	Описание задачи №24	2026-10-08 03:16:10.060636	2026-10-30	37	9	6	1	3
25	Задача №25	Описание задачи №25	2026-10-31 12:28:26.307362	2026-11-07	103	\N	1	1	1
26	Задача №26	Описание задачи №26	2026-10-29 12:35:19.380049	2026-11-19	12	9	5	1	2
27	Задача №27	Описание задачи №27	2026-10-13 17:42:59.138289	2026-10-27	69	7	4	1	2
28	Задача №28	Описание задачи №28	2026-10-19 15:56:57.97988	2026-10-26	106	\N	2	2	1
29	Задача №29	Описание задачи №29	2026-10-14 16:49:36.391398	2026-10-15	95	4	4	2	2
30	Задача №30	Описание задачи №30	2026-10-10 00:41:17.546592	2026-10-14	111	5	1	3	3
31	Задача №31	Описание задачи №31	2026-10-13 11:54:36.461577	2026-10-26	38	3	2	2	3
32	Задача №32	Описание задачи №32	2026-10-08 11:27:50.469444	2026-11-06	41	9	6	1	4
33	Задача №33	Описание задачи №33	2026-10-20 08:28:34.875329	2026-11-19	105	5	5	1	3
34	Задача №34	Описание задачи №34	2026-11-02 06:42:42.274836	2026-11-13	73	3	5	3	3
35	Задача №35	Описание задачи №35	2026-10-16 21:36:27.753899	2026-10-26	85	\N	6	3	1
36	Задача №36	Описание задачи №36	2026-10-30 04:27:25.48953	2026-11-24	59	10	1	2	2
37	Задача №37	Описание задачи №37	2026-10-03 12:06:25.704789	2026-10-27	15	10	2	1	2
38	Задача №38	Описание задачи №38	2026-10-21 02:39:45.640704	2026-11-09	45	5	5	3	3
39	Задача №39	Описание задачи №39	2026-10-04 19:25:18.536916	2026-10-22	12	4	2	2	3
40	Задача №40	Описание задачи №40	2026-10-27 11:56:20.663917	2026-11-25	119	\N	4	2	1
41	Задача №41	Описание задачи №41	2026-10-19 16:09:30.259421	2026-11-13	50	4	1	1	5
42	Задача №42	Описание задачи №42	2026-10-31 15:43:29.171038	2026-11-14	14	3	4	3	5
43	Задача №43	Описание задачи №43	2026-10-27 15:19:15.217171	2026-11-21	104	7	2	1	2
44	Задача №44	Описание задачи №44	2026-10-30 18:54:14.175653	2026-11-09	27	7	3	1	4
45	Задача №45	Описание задачи №45	2026-10-18 11:25:30.695729	2026-10-31	113	6	2	1	4
46	Задача №46	Описание задачи №46	2026-10-23 08:11:25.320688	2026-11-15	41	\N	3	3	1
47	Задача №47	Описание задачи №47	2026-10-09 15:15:20.299101	2026-10-22	88	4	6	1	4
48	Задача №48	Описание задачи №48	2026-10-23 00:11:51.300021	2026-11-01	24	10	3	3	3
49	Задача №49	Описание задачи №49	2026-10-28 06:01:40.86891	2026-11-02	86	7	1	1	2
50	Задача №50	Описание задачи №50	2026-10-15 06:02:07.097587	2026-11-03	60	\N	2	3	1
51	Задача №51	Описание задачи №51	2026-10-13 14:09:40.002558	2026-11-10	75	2	4	1	4
52	Задача №52	Описание задачи №52	2026-10-10 14:31:20.374095	2026-10-25	117	7	5	3	5
53	Задача №53	Описание задачи №53	2026-10-08 12:13:00.891986	2026-10-11	119	10	5	2	5
54	Задача №54	Описание задачи №54	2026-10-23 06:04:54.331064	2026-11-18	61	9	2	2	4
55	Задача №55	Описание задачи №55	2026-10-24 18:49:59.005084	2026-11-20	83	10	1	1	4
56	Задача №56	Описание задачи №56	2026-10-31 00:30:03.389871	2026-11-18	26	10	1	3	4
57	Задача №57	Описание задачи №57	2026-10-31 05:16:54.562534	2026-11-02	39	10	1	3	3
58	Задача №58	Описание задачи №58	2026-10-24 19:32:55.215847	2026-11-15	77	2	6	1	4
59	Задача №59	Описание задачи №59	2026-10-15 02:20:29.437913	2026-11-07	106	7	2	2	5
60	Задача №60	Описание задачи №60	2026-10-06 19:33:23.103943	2026-11-03	65	8	6	1	3
61	Задача №61	Описание задачи №61	2026-10-06 19:46:01.643237	2026-10-10	115	5	1	1	5
62	Задача №62	Описание задачи №62	2026-10-26 16:43:13.082959	2026-11-03	117	9	6	1	2
63	Задача №63	Описание задачи №63	2026-10-10 18:19:11.184419	2026-10-25	91	8	2	1	3
64	Задача №64	Описание задачи №64	2026-10-15 09:11:04.203956	2026-10-24	110	2	1	2	5
65	Задача №65	Описание задачи №65	2026-10-12 04:24:09.116314	2026-10-15	42	6	2	3	3
66	Задача №66	Описание задачи №66	2026-10-29 07:31:36.381699	2026-11-28	111	8	3	3	3
67	Задача №67	Описание задачи №67	2026-10-17 02:00:38.720173	2026-10-22	71	10	6	2	3
68	Задача №68	Описание задачи №68	2026-10-12 14:47:16.294417	2026-10-29	37	\N	1	3	1
69	Задача №69	Описание задачи №69	2026-10-21 23:25:08.608567	2026-10-31	82	\N	3	1	1
70	Задача №70	Описание задачи №70	2026-10-20 09:47:53.998718	2026-11-10	18	3	3	3	5
71	Задача №71	Описание задачи №71	2026-10-23 00:30:28.261648	2026-11-14	120	3	1	3	2
72	Задача №72	Описание задачи №72	2026-10-13 05:46:32.441254	2026-10-14	87	\N	1	1	1
73	Задача №73	Описание задачи №73	2026-10-12 16:43:03.874451	2026-10-26	111	3	2	3	5
74	Задача №74	Описание задачи №74	2026-10-17 17:44:18.67917	2026-11-05	18	2	4	2	4
75	Задача №75	Описание задачи №75	2026-10-31 13:01:29.986105	2026-11-21	94	2	1	3	5
76	Задача №76	Описание задачи №76	2026-10-18 12:56:14.92482	2026-11-14	99	9	5	3	2
77	Задача №77	Описание задачи №77	2026-10-21 08:36:40.786939	2026-10-28	116	10	4	1	2
78	Задача №78	Описание задачи №78	2026-10-10 04:25:06.81216	2026-10-20	63	8	4	1	4
79	Задача №79	Описание задачи №79	2026-10-07 20:45:43.03484	2026-10-11	37	10	1	1	2
80	Задача №80	Описание задачи №80	2026-11-01 23:42:49.153436	2026-11-24	83	5	4	2	2
81	Задача №81	Описание задачи №81	2026-10-04 22:12:57.151882	2026-10-11	81	8	1	1	4
82	Задача №82	Описание задачи №82	2026-10-25 10:29:40.317674	2026-11-03	71	9	5	3	3
83	Задача №83	Описание задачи №83	2026-10-03 18:25:03.399355	2026-10-18	86	4	2	2	4
84	Задача №84	Описание задачи №84	2026-10-21 03:27:56.092329	2026-11-08	24	5	5	2	2
85	Задача №85	Описание задачи №85	2026-10-29 19:35:07.525845	2026-11-25	98	6	6	1	5
86	Задача №86	Описание задачи №86	2026-10-17 05:02:39.042453	2026-11-02	77	7	2	1	4
87	Задача №87	Описание задачи №87	2026-10-31 15:56:44.596861	2026-11-18	67	5	1	2	2
88	Задача №88	Описание задачи №88	2026-10-11 06:21:36.192288	2026-10-17	59	8	5	1	4
89	Задача №89	Описание задачи №89	2026-10-13 19:39:38.019396	2026-10-28	54	10	2	2	4
90	Задача №90	Описание задачи №90	2026-10-16 11:16:15.426617	2026-10-29	30	4	6	2	3
91	Задача №91	Описание задачи №91	2026-10-03 16:06:22.057857	2026-10-30	59	3	6	3	5
92	Задача №92	Описание задачи №92	2026-10-07 15:19:46.057401	2026-10-17	30	3	3	2	2
93	Задача №93	Описание задачи №93	2026-10-28 05:21:46.465727	2026-11-20	37	10	3	2	3
94	Задача №94	Описание задачи №94	2026-11-01 20:39:11.271535	2026-11-17	15	3	6	1	2
95	Задача №95	Описание задачи №95	2026-10-09 09:56:29.484803	2026-10-18	34	6	2	1	3
96	Задача №96	Описание задачи №96	2026-10-13 05:47:41.139848	2026-10-20	107	4	5	1	3
97	Задача №97	Описание задачи №97	2026-10-03 12:30:44.581643	2026-11-01	43	6	2	2	5
98	Задача №98	Описание задачи №98	2026-10-22 21:29:17.825678	2026-11-21	33	\N	6	1	1
99	Задача №99	Описание задачи №99	2026-10-15 05:12:06.948774	2026-10-24	113	\N	2	3	1
100	Задача №100	Описание задачи №100	2026-10-04 15:06:19.728588	2026-10-27	71	\N	2	3	1
101	Задача №101	Описание задачи №101	2026-10-07 15:48:02.873717	2026-10-08	68	4	4	3	2
102	Задача №102	Описание задачи №102	2026-11-01 16:43:21.062053	2026-11-03	91	4	2	3	2
103	Задача №103	Описание задачи №103	2026-10-23 01:23:47.479447	2026-11-11	100	4	5	3	2
104	Задача №104	Описание задачи №104	2026-10-26 22:54:56.931544	2026-11-07	54	10	4	2	5
105	Задача №105	Описание задачи №105	2026-10-11 22:56:54.519725	2026-10-12	28	2	5	2	4
106	Задача №106	Описание задачи №106	2026-10-15 20:39:30.643287	2026-11-13	13	9	6	2	4
107	Задача №107	Описание задачи №107	2026-10-13 16:21:06.85728	2026-11-12	111	10	3	1	3
108	Задача №108	Описание задачи №108	2026-10-21 02:56:59.1585	2026-10-31	103	\N	6	2	1
109	Задача №109	Описание задачи №109	2026-10-22 13:08:42.619134	2026-11-07	117	7	1	3	2
110	Задача №110	Описание задачи №110	2026-10-11 15:51:11.060131	2026-10-17	104	5	1	2	5
111	Задача №111	Описание задачи №111	2026-10-18 20:23:44.761696	2026-11-04	38	2	2	1	5
112	Задача №112	Описание задачи №112	2026-10-13 01:45:59.456312	2026-10-14	64	6	2	2	3
113	Задача №113	Описание задачи №113	2026-10-20 10:51:42.107791	2026-10-22	71	7	4	1	4
114	Задача №114	Описание задачи №114	2026-10-19 12:43:31.682908	2026-11-07	77	10	1	1	2
115	Задача №115	Описание задачи №115	2026-10-17 18:31:30.078367	2026-11-14	119	10	2	1	5
116	Задача №116	Описание задачи №116	2026-10-11 09:49:35.878762	2026-10-12	94	8	2	3	3
117	Задача №117	Описание задачи №117	2026-10-08 13:33:22.623179	2026-10-17	80	3	3	3	5
118	Задача №118	Описание задачи №118	2026-10-05 00:01:40.78478	2026-10-15	19	4	1	1	3
119	Задача №119	Описание задачи №119	2026-10-10 23:35:55.230416	2026-10-31	96	7	6	1	3
120	Задача №120	Описание задачи №120	2026-10-21 03:47:02.84482	2026-10-28	113	6	4	3	2
121	Задача №121	Описание задачи №121	2026-10-07 00:01:52.971754	2026-10-17	19	5	6	2	4
122	Задача №122	Описание задачи №122	2026-10-14 20:55:48.897874	2026-11-02	71	2	2	3	5
123	Задача №123	Описание задачи №123	2026-10-30 01:07:11.943519	2026-10-31	33	\N	1	3	1
124	Задача №124	Описание задачи №124	2026-10-16 16:07:25.295612	2026-10-31	38	9	5	2	2
125	Задача №125	Описание задачи №125	2026-10-31 23:47:12.340229	2026-11-20	13	9	5	2	2
126	Задача №126	Описание задачи №126	2026-10-08 14:37:47.431254	2026-10-31	29	3	3	1	2
127	Задача №127	Описание задачи №127	2026-10-27 09:07:00.241448	2026-11-16	28	9	2	3	5
128	Задача №128	Описание задачи №128	2026-10-07 09:22:34.227692	2026-10-21	48	7	4	3	5
129	Задача №129	Описание задачи №129	2026-10-16 17:07:49.677742	2026-10-25	99	\N	4	2	1
130	Задача №130	Описание задачи №130	2026-10-28 02:14:03.71715	2026-11-08	41	8	4	2	3
131	Задача №131	Описание задачи №131	2026-10-28 04:26:08.130291	2026-11-20	108	3	6	2	5
132	Задача №132	Описание задачи №132	2026-10-30 09:06:07.489187	2026-11-01	79	5	6	1	3
133	Задача №133	Описание задачи №133	2026-10-11 16:23:04.293735	2026-10-20	22	\N	2	3	1
134	Задача №134	Описание задачи №134	2026-10-11 19:39:08.063482	2026-10-16	16	2	4	1	3
135	Задача №135	Описание задачи №135	2026-10-21 02:12:28.555037	2026-10-28	105	2	5	2	5
136	Задача №136	Описание задачи №136	2026-10-28 12:41:54.887026	2026-11-10	96	2	5	2	4
137	Задача №137	Описание задачи №137	2026-10-10 06:58:10.962069	2026-11-08	36	2	5	3	2
138	Задача №138	Описание задачи №138	2026-10-08 12:10:00.402519	2026-10-09	16	5	4	3	3
139	Задача №139	Описание задачи №139	2026-10-06 01:54:03.866499	2026-10-07	112	8	3	3	5
140	Задача №140	Описание задачи №140	2026-10-26 16:39:07.454713	2026-11-12	79	7	5	3	2
141	Задача №141	Описание задачи №141	2026-10-17 00:16:53.005497	2026-10-25	58	2	5	2	2
142	Задача №142	Описание задачи №142	2026-10-23 06:48:47.439485	2026-11-18	116	2	4	2	5
143	Задача №143	Описание задачи №143	2026-10-31 02:38:04.629518	2026-11-29	97	3	4	1	2
144	Задача №144	Описание задачи №144	2026-10-12 03:49:29.248127	2026-10-13	74	\N	2	2	1
145	Задача №145	Описание задачи №145	2026-10-16 02:32:13.154291	2026-10-27	11	3	3	2	5
146	Задача №146	Описание задачи №146	2026-10-12 00:47:06.008229	2026-11-04	108	\N	1	2	1
147	Задача №147	Описание задачи №147	2026-10-28 07:07:00.067207	2026-11-07	109	9	4	1	3
148	Задача №148	Описание задачи №148	2026-10-07 19:33:18.264247	2026-10-09	24	\N	5	1	1
149	Задача №149	Описание задачи №149	2026-10-03 10:02:46.180462	2026-10-29	90	2	5	3	2
150	Задача №150	Описание задачи №150	2026-11-01 11:39:36.016153	2026-11-09	69	6	4	3	3
154	мыло	\N	2026-11-02 09:18:29.131531	2026-11-02	67	\N	3	1	1
\.


--
-- TOC entry 3535 (class 0 OID 26311)
-- Dependencies: 228
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: user1
--

COPY public.users (user_id, login, password_hash, full_name, email, role_id) FROM stdin;
1	user1	a722c63db8ec8625af6cf71cb8c2d939	Петров Пётр	user1@mail.ru	1
2	user2	c1572d05424d0ecb2a65ec6a82aeacbf	Сидоров Алексей	user2@mail.ru	2
3	user3	3afc79b597f88a72528e864cf81856d2	Смирнов Дмитрий	user3@mail.ru	2
4	user4	fc2921d9057ac44e549efaf0048b2512	Кузнецов Сергей	user4@mail.ru	2
5	user5	d35f6fa9a79434bcd17f8049714ebfcb	Попов Андрей	user5@mail.ru	2
6	user6	e9568c9ea43ab05188410a7cf85f9f5e	Лебедев Иван	user6@mail.ru	2
7	user7	8c96c3884a827355aed2c0f744594a52	Козлов Пётр	user7@mail.ru	2
8	user8	ccd3cd18225730c5edfc69f964b9d7b3	Иванов Алексей	user8@mail.ru	2
9	user9	c28cce9cbd2daf76f10eb54478bb0454	Петров Дмитрий	user9@mail.ru	2
10	user10	a3224611fd03510682690769d0195d66	Сидоров Сергей	user10@mail.ru	2
11	user11	0102812fbd5f73aa18aa0bae2cd8f79f	Смирнов Андрей	user11@mail.ru	3
12	user12	0bd0fe6372c64e09c4ae81e056a9dbda	Кузнецов Иван	user12@mail.ru	3
13	user13	c868bff94e54b8eddbdbce22159c0299	Попов Пётр	user13@mail.ru	3
14	user14	d1f38b569c772ebb8fa464e1a90c5a00	Лебедев Алексей	user14@mail.ru	3
15	user15	b279786ec5a7ed00dbe4d3fe1516c121	Козлов Дмитрий	user15@mail.ru	3
16	user16	66c99bf933f5e6bf3bf2052d66577ca8	Иванов Сергей	user16@mail.ru	3
17	user17	6c2a5c9ead1d7d6ba86c8764d5cad395	Петров Андрей	user17@mail.ru	3
18	user18	64152ab7368fc7ca6b3ef6b71e330b86	Сидоров Иван	user18@mail.ru	3
19	user19	1f61b744f2c9e8f49ae4c4965f39963f	Смирнов Пётр	user19@mail.ru	3
20	user20	90bfa11df19a9b9d429ccfa6997104df	Кузнецов Алексей	user20@mail.ru	3
21	user21	5cddd1f7857fd4ab8095f676fcf88835	Попов Дмитрий	user21@mail.ru	3
22	user22	b9974191c2e2806abb0ed0fe229ca0f6	Лебедев Сергей	user22@mail.ru	3
23	user23	b9b09ad3b376b828898d171e1cc2e05b	Козлов Андрей	user23@mail.ru	3
24	user24	87de23031d30a01efbb97ab885de862b	Иванов Иван	user24@mail.ru	3
25	user25	41e4652a622b10077ff4c22717dc57fd	Петров Пётр	user25@mail.ru	3
26	user26	ea8852d0353318fdf7c0fa2769fe2c35	Сидоров Алексей	user26@mail.ru	3
27	user27	713fdc6c473ce5e66a6276686a3c745f	Смирнов Дмитрий	user27@mail.ru	3
28	user28	421b66e92350b35dc2e8c67948b1eb74	Кузнецов Сергей	user28@mail.ru	3
29	user29	6cf1cd514774dd611a9a07ff764f3324	Попов Андрей	user29@mail.ru	3
30	user30	60d589174ca2b89351a41d90a8c9c2cf	Лебедев Иван	user30@mail.ru	3
31	user31	d111fad6810cfa1a59069cebd3ad85c4	Козлов Пётр	user31@mail.ru	3
32	user32	a0ec99b64a6cb5129ec685b0c49cca44	Иванов Алексей	user32@mail.ru	3
33	user33	7a33c0fc3823abdb9ec8b761d8268c33	Петров Дмитрий	user33@mail.ru	3
34	user34	9e8843837f5c8c0a1c8b4d662c3f17ed	Сидоров Сергей	user34@mail.ru	3
35	user35	9c840fa2785637c170c854d2fd449569	Смирнов Андрей	user35@mail.ru	3
36	user36	8906431425b6a2e55bf7805f09f3acf4	Кузнецов Иван	user36@mail.ru	3
37	user37	3b2eb393f7753a761bbc94645e16fbe8	Попов Пётр	user37@mail.ru	3
38	user38	985982a99954f66ad4f64a719b83f5bb	Лебедев Алексей	user38@mail.ru	3
39	user39	4cfe645aadbf4dc06f93db8369ce7e4e	Козлов Дмитрий	user39@mail.ru	3
40	user40	a2d974c9e262fe021854b6bc2f68f0e1	Иванов Сергей	user40@mail.ru	3
41	user41	081c83bb29106f359a14c130c9c62037	Петров Андрей	user41@mail.ru	3
42	user42	a1ee851405ed0cb0aaac4b981d392f85	Сидоров Иван	user42@mail.ru	3
43	user43	48ffa8152062285137eb997803989d6e	Смирнов Пётр	user43@mail.ru	3
44	user44	bb0c54f71b801c050d54cdfd0c0048aa	Кузнецов Алексей	user44@mail.ru	3
45	user45	60e1d01d8141ebbc34fa875d60408b50	Попов Дмитрий	user45@mail.ru	3
46	user46	4798f8bbc1b59a99929570bc86708d6e	Лебедев Сергей	user46@mail.ru	3
47	user47	7b94cbbd016561fc0aaf6f2605dfaf0f	Козлов Андрей	user47@mail.ru	3
48	user48	2ec9a8f824cb94b93221f784b64cebc1	Иванов Иван	user48@mail.ru	3
49	user49	f1d2da0fc31c0241c64cadb055619fec	Петров Пётр	user49@mail.ru	3
50	user50	1b5434e51613f5776d6d01401ae66810	Сидоров Алексей	user50@mail.ru	3
51	user51	10cc7bfa2d305f548f7e776c347deb6e	Смирнов Дмитрий	user51@mail.ru	3
52	user52	a847821be34f0845ef3bb5f8afd5a165	Кузнецов Сергей	user52@mail.ru	3
53	user53	a8ee99169424396fcb39bbbe9157bef5	Попов Андрей	user53@mail.ru	3
54	user54	43d4e703cb368581ed96a819d8c5b024	Лебедев Иван	user54@mail.ru	3
55	user55	3d838624e9bec75f0e221d86de10bad1	Козлов Пётр	user55@mail.ru	3
56	user56	2b542a9cfb7c9287fedc418c8ae344fe	Иванов Алексей	user56@mail.ru	3
57	user57	f64ace1f62db8ee736750baaa35eb548	Петров Дмитрий	user57@mail.ru	3
58	user58	12910b0e7dd5462919c3c44b9c0ee921	Сидоров Сергей	user58@mail.ru	3
59	user59	da713d2d60c1d0e62b360cfe2a3b0dfd	Смирнов Андрей	user59@mail.ru	3
60	user60	11c297a8a5c00c347cf25578ca05be98	Кузнецов Иван	user60@mail.ru	3
61	user61	4c35173f361a00720281f6696d5497d2	Попов Пётр	user61@mail.ru	3
62	user62	e463a41747235d08983c4b1a02ef3f97	Лебедев Алексей	user62@mail.ru	3
63	user63	dbfd193d95963b97b5bdef8e0813f150	Козлов Дмитрий	user63@mail.ru	3
64	user64	7bdfb4abf690d9e0d300a41e0368cb1a	Иванов Сергей	user64@mail.ru	3
65	user65	776efe1a5250f1457ef42eefe2e4207f	Петров Андрей	user65@mail.ru	3
66	user66	67f361b7b9a8f2c3a47de5155a63c438	Сидоров Иван	user66@mail.ru	3
67	user67	29577c75948122f845a0040074fbcc9c	Смирнов Пётр	user67@mail.ru	3
68	user68	74036eca6fda0e059caa2270fb606976	Кузнецов Алексей	user68@mail.ru	3
69	user69	2914bb1c972f10b0c791d0850402e30e	Попов Дмитрий	user69@mail.ru	3
70	user70	4aee7ac302b5286c38e5612a1943984b	Лебедев Сергей	user70@mail.ru	3
71	user71	edf21996c5d3f610253200c788212fa5	Козлов Андрей	user71@mail.ru	3
72	user72	4694255d912986dc6e868f83e38d5f7f	Иванов Иван	user72@mail.ru	3
73	user73	40fffb0221cc19631c0f5595c306edc1	Петров Пётр	user73@mail.ru	3
74	user74	75e66dbf7aff26079fca4a85e12bd460	Сидоров Алексей	user74@mail.ru	3
75	user75	2739409ff90bec6063450b8943c195bf	Смирнов Дмитрий	user75@mail.ru	3
76	user76	9bfac160f5a78d0c98ac6b49b7df5ca0	Кузнецов Сергей	user76@mail.ru	3
77	user77	c5373b97ce792ac4ebf359aed34ac6e4	Попов Андрей	user77@mail.ru	3
78	user78	6259e999af863247da72a6562ff934ea	Лебедев Иван	user78@mail.ru	3
79	user79	9eb90e2ed25221038f37acea264eb936	Козлов Пётр	user79@mail.ru	3
80	user80	7cb4cb209f8935f7f56edc512e856c4d	Иванов Алексей	user80@mail.ru	3
81	user81	ec4ce41f9f8a3ffd44301a28497690c2	Петров Дмитрий	user81@mail.ru	3
82	user82	3bb611dda82099012eddf93eb1158871	Сидоров Сергей	user82@mail.ru	3
83	user83	171cb788f52566855ef67b692516aba0	Смирнов Андрей	user83@mail.ru	3
84	user84	e7f796bba6efd546a596f472017b0dd7	Кузнецов Иван	user84@mail.ru	3
85	user85	df57acf23be491578114670286c8cf25	Попов Пётр	user85@mail.ru	3
86	user86	9a0ee4c07fcd7f8633493711dd946075	Лебедев Алексей	user86@mail.ru	3
87	user87	56cc57953404180625954792cbec6213	Козлов Дмитрий	user87@mail.ru	3
88	user88	8f0bef6385de606f62b2e8a625597eda	Иванов Сергей	user88@mail.ru	3
89	user89	9b325d6546cb626e3cf0631f750e9164	Петров Андрей	user89@mail.ru	3
90	user90	9d4bfaf9283e6f2da337775805412cc6	Сидоров Иван	user90@mail.ru	3
91	user91	6514168770a1c8206313e382a35cdafe	Смирнов Пётр	user91@mail.ru	3
92	user92	1253d878dbbaf2190f5cbb00db1e47c8	Кузнецов Алексей	user92@mail.ru	3
93	user93	55134ed01c35b7c987a0c88045c57b9a	Попов Дмитрий	user93@mail.ru	3
94	user94	e42cd804c0043728ae099eb793555a0f	Лебедев Сергей	user94@mail.ru	3
95	user95	52cd5eda6d9e928ed2e6c65ef2bf1112	Козлов Андрей	user95@mail.ru	3
96	user96	27eabd1ded28f060fff0a374e5fa5624	Иванов Иван	user96@mail.ru	3
97	user97	228cc33f0153287add65b6041e56a0c0	Петров Пётр	user97@mail.ru	3
98	user98	cf8f54347eea1c76e44614536ef74e04	Сидоров Алексей	user98@mail.ru	3
99	user99	0c4f5f8fd16ab0b20a152fab22c3c11c	Смирнов Дмитрий	user99@mail.ru	3
100	user100	2a6fbe6b80bfb6de039833b273c51851	Кузнецов Сергей	user100@mail.ru	3
101	user101	8be94dd00b806f02ba760b745f7294eb	Попов Андрей	user101@mail.ru	3
102	user102	6c98e7728a280119f72066616bfa0412	Лебедев Иван	user102@mail.ru	3
103	user103	9a0817112e6587400174d358f5faf323	Козлов Пётр	user103@mail.ru	3
104	user104	15b1aac8de09b5902c29a657dbeb2d63	Иванов Алексей	user104@mail.ru	3
105	user105	8dca389c3b25d79a9f2252ab5e48a6fe	Петров Дмитрий	user105@mail.ru	3
106	user106	287f5d7618e8a91c939f8941901f23fc	Сидоров Сергей	user106@mail.ru	3
107	user107	1c081c05d1ef0a094031f5dad9982113	Смирнов Андрей	user107@mail.ru	3
108	user108	4f80b4ee866cf723eddfac1db1acac3f	Кузнецов Иван	user108@mail.ru	3
109	user109	98e8d76bfd13a182300ade652cd73028	Попов Пётр	user109@mail.ru	3
110	user110	48de6d60166d36af8a3803fc67893c77	Лебедев Алексей	user110@mail.ru	3
111	user111	d2feb20b125b5376aef0ead76092738b	Козлов Дмитрий	user111@mail.ru	3
112	user112	02af9113f12b3d2f63f4f4c65e54c313	Иванов Сергей	user112@mail.ru	3
113	user113	9f75046803423353b1683f0c16bdf741	Петров Андрей	user113@mail.ru	3
114	user114	a161173f92018c8f41a00b810d87009f	Сидоров Иван	user114@mail.ru	3
115	user115	ddc3069ba9aa67a8d24e7722fd52e2ad	Смирнов Пётр	user115@mail.ru	3
116	user116	4628db7ec16c332e5e0f7de78225cc06	Кузнецов Алексей	user116@mail.ru	3
117	user117	107ef451edac7240419c4408f1af3dab	Попов Дмитрий	user117@mail.ru	3
118	user118	b8082b10e5d12a19806464ac3dd0ebdf	Лебедев Сергей	user118@mail.ru	3
119	user119	e1b1c6d7d553317f863955521ef2e05f	Козлов Андрей	user119@mail.ru	3
120	user120	6160d7b839813c22bbd050f82abc2897	Иванов Иван	user120@mail.ru	3
123	user7756	fcea920f7412b5da7be0cf42b8c93759	trqgujhqgjgda	bedwhfdvds@ail.com	3
\.


--
-- TOC entry 3553 (class 0 OID 0)
-- Dependencies: 221
-- Name: categories_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.categories_category_id_seq', 6, true);


--
-- TOC entry 3554 (class 0 OID 0)
-- Dependencies: 223
-- Name: priorities_priority_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.priorities_priority_id_seq', 3, true);


--
-- TOC entry 3555 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.roles_role_id_seq', 3, true);


--
-- TOC entry 3556 (class 0 OID 0)
-- Dependencies: 225
-- Name: statuses_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.statuses_status_id_seq', 5, true);


--
-- TOC entry 3557 (class 0 OID 0)
-- Dependencies: 231
-- Name: task_history_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.task_history_history_id_seq', 127, true);


--
-- TOC entry 3558 (class 0 OID 0)
-- Dependencies: 229
-- Name: tasks_task_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.tasks_task_id_seq', 154, true);


--
-- TOC entry 3559 (class 0 OID 0)
-- Dependencies: 227
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: user1
--

SELECT pg_catalog.setval('public.users_user_id_seq', 123, true);


--
-- TOC entry 3341 (class 2606 OID 26287)
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- TOC entry 3343 (class 2606 OID 26285)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (category_id);


--
-- TOC entry 3345 (class 2606 OID 26298)
-- Name: priorities priorities_name_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.priorities
    ADD CONSTRAINT priorities_name_key UNIQUE (name);


--
-- TOC entry 3347 (class 2606 OID 26296)
-- Name: priorities priorities_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.priorities
    ADD CONSTRAINT priorities_pkey PRIMARY KEY (priority_id);


--
-- TOC entry 3337 (class 2606 OID 26276)
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- TOC entry 3339 (class 2606 OID 26274)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (role_id);


--
-- TOC entry 3349 (class 2606 OID 26309)
-- Name: statuses statuses_name_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.statuses
    ADD CONSTRAINT statuses_name_key UNIQUE (name);


--
-- TOC entry 3351 (class 2606 OID 26307)
-- Name: statuses statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.statuses
    ADD CONSTRAINT statuses_pkey PRIMARY KEY (status_id);


--
-- TOC entry 3361 (class 2606 OID 26388)
-- Name: task_history task_history_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.task_history
    ADD CONSTRAINT task_history_pkey PRIMARY KEY (history_id);


--
-- TOC entry 3359 (class 2606 OID 26350)
-- Name: tasks tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_pkey PRIMARY KEY (task_id);


--
-- TOC entry 3353 (class 2606 OID 26328)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 3355 (class 2606 OID 26326)
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- TOC entry 3357 (class 2606 OID 26324)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 3373 (class 2620 OID 26419)
-- Name: categories trg_categories_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_categories_id BEFORE UPDATE ON public.categories FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('category_id');


--
-- TOC entry 3374 (class 2620 OID 26420)
-- Name: priorities trg_priorities_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_priorities_id BEFORE UPDATE ON public.priorities FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('priority_id');


--
-- TOC entry 3372 (class 2620 OID 26418)
-- Name: roles trg_roles_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_roles_id BEFORE UPDATE ON public.roles FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('role_id');


--
-- TOC entry 3375 (class 2620 OID 26421)
-- Name: statuses trg_statuses_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_statuses_id BEFORE UPDATE ON public.statuses FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('status_id');


--
-- TOC entry 3378 (class 2620 OID 26424)
-- Name: task_history trg_task_history_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_task_history_id BEFORE UPDATE ON public.task_history FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('history_id');


--
-- TOC entry 3377 (class 2620 OID 26423)
-- Name: tasks trg_tasks_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_tasks_id BEFORE UPDATE ON public.tasks FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('task_id');


--
-- TOC entry 3376 (class 2620 OID 26422)
-- Name: users trg_users_id; Type: TRIGGER; Schema: public; Owner: user1
--

CREATE TRIGGER trg_users_id BEFORE UPDATE ON public.users FOR EACH ROW EXECUTE FUNCTION public.prevent_id_change('user_id');


--
-- TOC entry 3368 (class 2606 OID 26404)
-- Name: task_history task_history_new_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.task_history
    ADD CONSTRAINT task_history_new_status_id_fkey FOREIGN KEY (new_status_id) REFERENCES public.statuses(status_id);


--
-- TOC entry 3369 (class 2606 OID 26399)
-- Name: task_history task_history_old_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.task_history
    ADD CONSTRAINT task_history_old_status_id_fkey FOREIGN KEY (old_status_id) REFERENCES public.statuses(status_id);


--
-- TOC entry 3370 (class 2606 OID 26394)
-- Name: task_history task_history_task_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.task_history
    ADD CONSTRAINT task_history_task_id_fkey FOREIGN KEY (task_id) REFERENCES public.tasks(task_id) ON DELETE CASCADE;


--
-- TOC entry 3371 (class 2606 OID 26389)
-- Name: task_history task_history_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.task_history
    ADD CONSTRAINT task_history_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- TOC entry 3363 (class 2606 OID 26351)
-- Name: tasks tasks_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.users(user_id);


--
-- TOC entry 3364 (class 2606 OID 26361)
-- Name: tasks tasks_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(category_id);


--
-- TOC entry 3365 (class 2606 OID 26356)
-- Name: tasks tasks_manager_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_manager_id_fkey FOREIGN KEY (manager_id) REFERENCES public.users(user_id);


--
-- TOC entry 3366 (class 2606 OID 26366)
-- Name: tasks tasks_priority_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_priority_id_fkey FOREIGN KEY (priority_id) REFERENCES public.priorities(priority_id);


--
-- TOC entry 3367 (class 2606 OID 26371)
-- Name: tasks tasks_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_status_id_fkey FOREIGN KEY (status_id) REFERENCES public.statuses(status_id);


--
-- TOC entry 3362 (class 2606 OID 26329)
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: user1
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(role_id);


-- Completed on 2026-11-02 14:27:18

--
-- PostgreSQL database dump complete
--

\unrestrict doDD20F9g1BvPRjL3KRZmjyAjLPhDdPm1hyCwb5XyvyT8JeAZguvCP8P87tAwvV

-- Completed on 2026-11-02 14:27:18

--
-- PostgreSQL database cluster dump complete
--

