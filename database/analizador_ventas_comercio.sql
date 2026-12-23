--
-- PostgreSQL database dump
--


-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-23 14:14:30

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
-- TOC entry 222 (class 1259 OID 16411)
-- Name: detalle_venta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.detalle_venta (
    id_venta integer NOT NULL,
    id_producto integer NOT NULL,
    cantidad integer,
    precio_unitario numeric(10,2)
);



--
-- TOC entry 220 (class 1259 OID 16394)
-- Name: productos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.productos (
    id_producto integer NOT NULL,
    nombre character varying(100),
    categoria character varying(50),
    id_proveedor integer,
    precio_compra numeric(10,2),
    precio_venta numeric(10,2),
    fecha_vencimiento date
);



--
-- TOC entry 219 (class 1259 OID 16388)
-- Name: proveedores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.proveedores (
    id_proveedor integer NOT NULL,
    nombre character varying(100)
);



--
-- TOC entry 221 (class 1259 OID 16405)
-- Name: ventas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ventas (
    id_venta integer NOT NULL,
    fecha date,
    metodo_pago character varying(30)
);



--
-- TOC entry 4981 (class 0 OID 16411)
-- Dependencies: 222
-- Data for Name: detalle_venta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.detalle_venta (id_venta, id_producto, cantidad, precio_unitario) FROM stdin;
1	1	2	1200.00
1	3	1	1100.00
2	2	3	1300.00
2	5	2	700.00
3	4	1	2500.00
3	3	2	1100.00
4	1	1	1200.00
4	4	2	2500.00
5	2	2	1300.00
5	5	3	700.00
\.


--
-- TOC entry 4979 (class 0 OID 16394)
-- Dependencies: 220
-- Data for Name: productos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.productos (id_producto, nombre, categoria, id_proveedor, precio_compra, precio_venta, fecha_vencimiento) FROM stdin;
1	Galletitas	Almacén	1	800.00	1200.00	2027-06-15
2	Arroz	Almacén	2	900.00	1300.00	2027-08-20
3	Gaseosa	Bebidas	3	700.00	1100.00	2027-04-10
4	Yerba	Almacén	2	1800.00	2500.00	2027-09-30
5	Agua	Bebidas	3	400.00	700.00	2027-05-12
\.


--
-- TOC entry 4978 (class 0 OID 16388)
-- Dependencies: 219
-- Data for Name: proveedores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.proveedores (id_proveedor, nombre) FROM stdin;
1	Distribuidora Norte
2	Alimentos del Sur
3	Bebidas Central
\.


--
-- TOC entry 4980 (class 0 OID 16405)
-- Dependencies: 221
-- Data for Name: ventas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ventas (id_venta, fecha, metodo_pago) FROM stdin;
1	2026-09-01	Efectivo
2	2026-09-02	Tarjeta de débito
3	2026-09-03	Mercado Pago
4	2026-09-05	Efectivo
5	2026-09-06	Tarjeta de crédito
\.


--
-- TOC entry 4827 (class 2606 OID 16417)
-- Name: detalle_venta detalle_venta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_venta
    ADD CONSTRAINT detalle_venta_pkey PRIMARY KEY (id_venta, id_producto);


--
-- TOC entry 4823 (class 2606 OID 16399)
-- Name: productos productos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productos
    ADD CONSTRAINT productos_pkey PRIMARY KEY (id_producto);


--
-- TOC entry 4821 (class 2606 OID 16393)
-- Name: proveedores proveedores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.proveedores
    ADD CONSTRAINT proveedores_pkey PRIMARY KEY (id_proveedor);


--
-- TOC entry 4825 (class 2606 OID 16410)
-- Name: ventas ventas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ventas
    ADD CONSTRAINT ventas_pkey PRIMARY KEY (id_venta);


--
-- TOC entry 4829 (class 2606 OID 16423)
-- Name: detalle_venta detalle_venta_id_producto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_venta
    ADD CONSTRAINT detalle_venta_id_producto_fkey FOREIGN KEY (id_producto) REFERENCES public.productos(id_producto);


--
-- TOC entry 4830 (class 2606 OID 16418)
-- Name: detalle_venta detalle_venta_id_venta_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_venta
    ADD CONSTRAINT detalle_venta_id_venta_fkey FOREIGN KEY (id_venta) REFERENCES public.ventas(id_venta);


--
-- TOC entry 4828 (class 2606 OID 16400)
-- Name: productos productos_id_proveedor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.productos
    ADD CONSTRAINT productos_id_proveedor_fkey FOREIGN KEY (id_proveedor) REFERENCES public.proveedores(id_proveedor);


-- Completed on 2026-12-23 14:14:30

--
-- PostgreSQL database dump complete
--
