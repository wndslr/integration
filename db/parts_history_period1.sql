--
-- PostgreSQL database dump
--

\restrict Tib4MdgLfLDv7vtbrWUPOVEChgA0X8w9dsjDHT3IeZTsZCBDdDtc59pmaZM90nc

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg13+1)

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
-- Name: parts_history; Type: TABLE; Schema: public; Owner: integration_user
--

CREATE TABLE public.parts_history (
    part_code text NOT NULL,
    part_name text,
    part_description text,
    part_type text,
    part_status text,
    part_price text,
    part_quantity integer,
    cms_updated_at text,
    active_in_cms boolean DEFAULT true NOT NULL,
    first_seen_at timestamp with time zone DEFAULT now() NOT NULL,
    last_synced_at timestamp with time zone
);


ALTER TABLE public.parts_history OWNER TO integration_user;

--
-- Data for Name: parts_history; Type: TABLE DATA; Schema: public; Owner: integration_user
--

COPY public.parts_history (part_code, part_name, part_description, part_type, part_status, part_price, part_quantity, cms_updated_at, active_in_cms, first_seen_at, last_synced_at) FROM stdin;
SPARE-1	Spare Part 1	Description for spare part 1	BRAKE	DAMAGED	16	26	2026-12-04T12:07:56.043030006	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-2	Spare Part 2	Description for spare part 2	BRAKE	RESERVED	45	9	2026-12-04T12:07:56.043210910	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-3	Spare Part 3	Description for spare part 3	GEARBOX	RESERVED	0	10	2026-12-04T12:07:56.043217707	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-4	Spare Part 4	Description for spare part 4	BATTERY	OUT_OF_STOCK	2	49	2026-12-04T12:07:56.043221980	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-5	Spare Part 5	Description for spare part 5	ENGINE	IN_TRANSIT	4	32	2026-12-04T12:07:56.043231665	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-6	Spare Part 6	Description for spare part 6	CLUTCH	IN_TRANSIT	27	49	2026-12-04T12:07:56.043237803	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-7	Spare Part 7	Description for spare part 7	BRAKE	DAMAGED	15	11	2026-12-04T12:07:56.043241826	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-8	Spare Part 8	Description for spare part 8	ENGINE	DAMAGED	28	25	2026-12-04T12:07:56.043245694	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-9	Spare Part 9	Description for spare part 9	BRAKE	OUT_OF_STOCK	39	20	2026-12-04T12:07:56.043261253	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-10	Spare Part 10	Description for spare part 10	GEARBOX	RESERVED	25	37	2026-12-04T12:07:56.043266536	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-11	Spare Part 11	Description for spare part 11	RADIATOR	AVAILABLE	45	36	2026-12-04T12:07:56.043270546	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-12	Spare Part 12	Description for spare part 12	BATTERY	AVAILABLE	26	33	2026-12-04T12:07:56.043279832	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-13	Spare Part 13	Description for spare part 13	ENGINE	OUT_OF_STOCK	15	49	2026-12-04T12:07:56.043286323	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-14	Spare Part 14	Description for spare part 14	BRAKE	AVAILABLE	39	35	2026-12-04T12:07:56.043290322	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-15	Spare Part 15	Description for spare part 15	TIRE	IN_TRANSIT	49	47	2026-12-04T12:07:56.043294216	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-16	Spare Part 16	Description for spare part 16	ENGINE	IN_TRANSIT	38	1	2026-12-04T12:07:56.043303467	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-17	Spare Part 17	Description for spare part 17	TIRE	DAMAGED	22	48	2026-12-04T12:07:56.043309375	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-18	Spare Part 18	Description for spare part 18	ENGINE	AVAILABLE	24	15	2026-12-04T12:07:56.043315693	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-19	Spare Part 19	Description for spare part 19	BRAKE	OUT_OF_STOCK	19	5	2026-12-04T12:07:56.043324074	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-20	Spare Part 20	Description for spare part 20	CLUTCH	AVAILABLE	47	33	2026-12-04T12:07:56.043329909	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-21	Spare Part 21	Description for spare part 21	BATTERY	DAMAGED	43	24	2026-12-04T12:07:56.043333790	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-22	Spare Part 22	Description for spare part 22	ENGINE	OUT_OF_STOCK	33	26	2026-12-04T12:07:56.043337624	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-23	Spare Part 23	Description for spare part 23	ENGINE	DAMAGED	11	18	2026-12-04T12:07:56.043346340	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-24	Spare Part 24	Description for spare part 24	BATTERY	OUT_OF_STOCK	2	31	2026-12-04T12:07:56.043351794	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-25	Spare Part 25	Description for spare part 25	BATTERY	AVAILABLE	16	16	2026-12-04T12:07:56.043355739	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-26	Spare Part 26	Description for spare part 26	GEARBOX	OUT_OF_STOCK	30	19	2026-12-04T12:07:56.043359714	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-27	Spare Part 27	Description for spare part 27	CLUTCH	AVAILABLE	37	46	2026-12-04T12:07:56.043370622	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-28	Spare Part 28	Description for spare part 28	TIRE	OUT_OF_STOCK	30	21	2026-12-04T12:07:56.043375102	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-29	Spare Part 29	Description for spare part 29	BRAKE	DAMAGED	11	2	2026-12-04T12:07:56.043378989	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-30	Spare Part 30	Description for spare part 30	BATTERY	AVAILABLE	15	14	2026-12-04T12:07:56.043399741	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-31	Spare Part 31	Description for spare part 31	TIRE	RESERVED	38	36	2026-12-04T12:07:56.043427434	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-32	Spare Part 32	Description for spare part 32	BATTERY	AVAILABLE	17	5	2026-12-04T12:07:56.043432449	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-33	Spare Part 33	Description for spare part 33	ENGINE	IN_TRANSIT	38	40	2026-12-04T12:07:56.043436129	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-34	Spare Part 34	Description for spare part 34	TIRE	IN_TRANSIT	45	25	2026-12-04T12:07:56.043447749	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-35	Spare Part 35	Description for spare part 35	ENGINE	OUT_OF_STOCK	12	34	2026-12-04T12:07:56.043454586	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-36	Spare Part 36	Description for spare part 36	RADIATOR	IN_TRANSIT	29	13	2026-12-04T12:07:56.043458751	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-37	Spare Part 37	Description for spare part 37	RADIATOR	DAMAGED	45	45	2026-12-04T12:07:56.043469347	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-38	Spare Part 38	Description for spare part 38	TIRE	OUT_OF_STOCK	3	7	2026-12-04T12:07:56.043474188	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-39	Spare Part 39	Description for spare part 39	GEARBOX	DAMAGED	38	23	2026-12-04T12:07:56.043478144	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-40	Spare Part 40	Description for spare part 40	TIRE	RESERVED	17	33	2026-12-04T12:07:56.043482014	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-41	Spare Part 41	Description for spare part 41	BATTERY	IN_TRANSIT	15	42	2026-12-04T12:07:56.043491512	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-42	Spare Part 42	Description for spare part 42	BATTERY	DAMAGED	15	40	2026-12-04T12:07:56.043496114	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-43	Spare Part 43	Description for spare part 43	RADIATOR	AVAILABLE	34	44	2026-12-04T12:07:56.043500008	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-44	Spare Part 44	Description for spare part 44	BRAKE	RESERVED	39	14	2026-12-04T12:07:56.043511009	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-45	Spare Part 45	Description for spare part 45	BATTERY	IN_TRANSIT	36	43	2026-12-04T12:07:56.043517693	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-46	Spare Part 46	Description for spare part 46	BATTERY	DAMAGED	35	42	2026-12-04T12:07:56.043526111	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-47	Spare Part 47	Description for spare part 47	ENGINE	IN_TRANSIT	37	29	2026-12-04T12:07:56.043537178	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-48	Spare Part 48	Description for spare part 48	BRAKE	RESERVED	30	36	2026-12-04T12:07:56.043564276	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-49	Spare Part 49	Description for spare part 49	TIRE	OUT_OF_STOCK	29	40	2026-12-04T12:07:56.043573167	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
SPARE-50	Spare Part 50	Description for spare part 50	BATTERY	AVAILABLE	20	25	2026-12-04T12:07:56.043580902	t	2026-12-16 13:23:14.394857+00	2026-12-16 13:23:14.36+00
\.


--
-- Name: parts_history parts_history_pkey; Type: CONSTRAINT; Schema: public; Owner: integration_user
--

ALTER TABLE ONLY public.parts_history
    ADD CONSTRAINT parts_history_pkey PRIMARY KEY (part_code);


--
-- Name: idx_parts_history_active; Type: INDEX; Schema: public; Owner: integration_user
--

CREATE INDEX idx_parts_history_active ON public.parts_history USING btree (active_in_cms);


--
-- PostgreSQL database dump complete
--

\unrestrict Tib4MdgLfLDv7vtbrWUPOVEChgA0X8w9dsjDHT3IeZTsZCBDdDtc59pmaZM90nc

