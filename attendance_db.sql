--
-- PostgreSQL database dump
--

\restrict JoyoZ4gF0gRtacocO8fWnZ7zGU6ngq7ttk4Gg23m9BMRddP9h4MQaIEMXdiazqJ

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-04-15 14:23:13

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
-- TOC entry 223 (class 1259 OID 16408)
-- Name: Attendances; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Attendances" (
    id integer NOT NULL,
    "userId" integer,
    "checkIn" timestamp with time zone,
    "checkOut" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public."Attendances" OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16407)
-- Name: Attendances_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Attendances_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Attendances_id_seq" OWNER TO postgres;

--
-- TOC entry 5040 (class 0 OID 0)
-- Dependencies: 222
-- Name: Attendances_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Attendances_id_seq" OWNED BY public."Attendances".id;


--
-- TOC entry 225 (class 1259 OID 16418)
-- Name: Leaves; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Leaves" (
    id integer NOT NULL,
    "userId" integer,
    "startDate" timestamp with time zone,
    "endDate" timestamp with time zone,
    type character varying(255),
    reason character varying(255),
    status character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public."Leaves" OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16417)
-- Name: Leaves_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Leaves_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Leaves_id_seq" OWNER TO postgres;

--
-- TOC entry 5041 (class 0 OID 0)
-- Dependencies: 224
-- Name: Leaves_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Leaves_id_seq" OWNED BY public."Leaves".id;


--
-- TOC entry 219 (class 1259 OID 16389)
-- Name: SequelizeMeta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."SequelizeMeta" (
    name character varying(255) NOT NULL
);


ALTER TABLE public."SequelizeMeta" OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16396)
-- Name: Users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Users" (
    id integer NOT NULL,
    username character varying(255),
    password character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public."Users" OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16395)
-- Name: Users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Users_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Users_id_seq" OWNER TO postgres;

--
-- TOC entry 5042 (class 0 OID 0)
-- Dependencies: 220
-- Name: Users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Users_id_seq" OWNED BY public."Users".id;


--
-- TOC entry 4871 (class 2604 OID 16411)
-- Name: Attendances id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Attendances" ALTER COLUMN id SET DEFAULT nextval('public."Attendances_id_seq"'::regclass);


--
-- TOC entry 4872 (class 2604 OID 16421)
-- Name: Leaves id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Leaves" ALTER COLUMN id SET DEFAULT nextval('public."Leaves_id_seq"'::regclass);


--
-- TOC entry 4870 (class 2604 OID 16399)
-- Name: Users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users" ALTER COLUMN id SET DEFAULT nextval('public."Users_id_seq"'::regclass);


--
-- TOC entry 5032 (class 0 OID 16408)
-- Dependencies: 223
-- Data for Name: Attendances; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Attendances" (id, "userId", "checkIn", "checkOut", "createdAt", "updatedAt") FROM stdin;
1	1	2026-04-14 20:01:43.711+05:30	2026-04-14 20:03:25.839+05:30	2026-04-14 20:01:43.712+05:30	2026-04-14 20:03:25.839+05:30
2	2	2026-04-14 20:08:24.134+05:30	2026-04-14 20:28:50.427+05:30	2026-04-14 20:08:24.134+05:30	2026-04-14 20:28:50.427+05:30
3	3	2026-04-14 21:35:13.951+05:30	2026-04-14 21:35:21.753+05:30	2026-04-14 21:35:13.951+05:30	2026-04-14 21:35:21.753+05:30
4	4	2026-04-14 22:15:03.643+05:30	2026-04-14 22:15:10.665+05:30	2026-04-14 22:15:03.643+05:30	2026-04-14 22:15:10.665+05:30
5	3	2026-04-15 13:47:06.019+05:30	2026-04-15 13:47:30.937+05:30	2026-04-15 13:47:06.02+05:30	2026-04-15 13:47:30.937+05:30
\.


--
-- TOC entry 5034 (class 0 OID 16418)
-- Dependencies: 225
-- Data for Name: Leaves; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Leaves" (id, "userId", "startDate", "endDate", type, reason, status, "createdAt", "updatedAt") FROM stdin;
1	1	2026-04-15 05:30:00+05:30	2026-04-16 05:30:00+05:30	sick	Fever	pending	2026-04-14 20:37:44.37+05:30	2026-04-14 20:37:44.37+05:30
2	1	2026-03-01 05:30:00+05:30	2026-05-02 05:30:00+05:30	test	etest	pending	2026-04-14 21:17:55.174+05:30	2026-04-14 21:17:55.174+05:30
3	3	2026-04-24 05:30:00+05:30	2026-06-02 05:30:00+05:30	SICK	SICK	pending	2026-04-14 21:36:00.941+05:30	2026-04-14 21:36:00.941+05:30
4	3	2026-06-16 05:30:00+05:30	2026-07-03 05:30:00+05:30	xyzq	zyq	pending	2026-04-14 22:09:43.406+05:30	2026-04-14 22:09:43.406+05:30
5	4	2026-05-02 05:30:00+05:30	2026-05-04 05:30:00+05:30	sick	xyz	pending	2026-04-14 22:16:13.228+05:30	2026-04-14 22:16:13.228+05:30
\.


--
-- TOC entry 5028 (class 0 OID 16389)
-- Dependencies: 219
-- Data for Name: SequelizeMeta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."SequelizeMeta" (name) FROM stdin;
20260414141111-create-user.js
20260414142655-create-attendance.js
20260414150353-create-leave.js
\.


--
-- TOC entry 5030 (class 0 OID 16396)
-- Dependencies: 221
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Users" (id, username, password, "createdAt", "updatedAt") FROM stdin;
1	test	$2b$10$dcTFCmwkh/aAw8oEabihqOaymKeHtxtLR3GDhUpGrxMXTRZ/5gHCi	2026-04-14 19:54:11.141+05:30	2026-04-14 19:54:11.141+05:30
2	test2	$2b$10$pGAAtAYGXVWh.58ZCPwRR.JYPvprvU9RhhBCOytnN69yy1b0Ur18K	2026-04-14 20:07:24.938+05:30	2026-04-14 20:07:24.938+05:30
3	ace	$2b$10$DEgGvgUZgGMd8Ez6scdthekzBAVj2iALBGjuwFOzvqQ3ZG4WSRYV2	2026-04-14 21:34:58.407+05:30	2026-04-14 21:34:58.407+05:30
4	sunita	$2b$10$kf.kSOyPehC94HYaMNaL3OvrTEaI.6GDmZUmkhfN.zmL4zEPV.J1O	2026-04-14 22:14:50.015+05:30	2026-04-14 22:14:50.015+05:30
5	Ace123	$2b$10$bXBgIJSeNFhObJv4eNMPo.lOcPg344nyuszmmxa9YDZpj2Yp6SEbu	2026-04-15 10:47:53.864+05:30	2026-04-15 10:47:53.864+05:30
6	Ace	$2b$10$YQ0IZgv.VMS4/8RMweVx2.7eIeQewgIkQ6c7V08gXcvECcIz3s10i	2026-04-15 10:48:03.549+05:30	2026-04-15 10:48:03.549+05:30
\.


--
-- TOC entry 5043 (class 0 OID 0)
-- Dependencies: 222
-- Name: Attendances_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Attendances_id_seq"', 5, true);


--
-- TOC entry 5044 (class 0 OID 0)
-- Dependencies: 224
-- Name: Leaves_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Leaves_id_seq"', 5, true);


--
-- TOC entry 5045 (class 0 OID 0)
-- Dependencies: 220
-- Name: Users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Users_id_seq"', 8, true);


--
-- TOC entry 4878 (class 2606 OID 16416)
-- Name: Attendances Attendances_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Attendances"
    ADD CONSTRAINT "Attendances_pkey" PRIMARY KEY (id);


--
-- TOC entry 4880 (class 2606 OID 16428)
-- Name: Leaves Leaves_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Leaves"
    ADD CONSTRAINT "Leaves_pkey" PRIMARY KEY (id);


--
-- TOC entry 4874 (class 2606 OID 16394)
-- Name: SequelizeMeta SequelizeMeta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SequelizeMeta"
    ADD CONSTRAINT "SequelizeMeta_pkey" PRIMARY KEY (name);


--
-- TOC entry 4876 (class 2606 OID 16406)
-- Name: Users Users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_pkey" PRIMARY KEY (id);


-- Completed on 2026-04-15 14:23:14

--
-- PostgreSQL database dump complete
--

\unrestrict JoyoZ4gF0gRtacocO8fWnZ7zGU6ngq7ttk4Gg23m9BMRddP9h4MQaIEMXdiazqJ

