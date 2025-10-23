--
-- PostgreSQL database dump
--

\restrict hfQFdTWmpzBtn4mjUFy8xJtf6Ykxa1L7Objy0f0nqH5JKun82MWDk2gJmzXh2d1

-- Dumped from database version 16.10 (Ubuntu 16.10-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.10 (Ubuntu 16.10-0ubuntu0.24.04.1)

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
-- Name: palabras_quimica; Type: TABLE; Schema: quimica; Owner: chem_user
--

CREATE TABLE quimica.palabras_quimica (
    id integer NOT NULL,
    palabra text NOT NULL,
    porcentaje_identidad smallint NOT NULL,
    sinonimos text[] DEFAULT '{}'::text[],
    notas text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT palabras_quimica_porcentaje_identidad_check CHECK (((porcentaje_identidad >= 0) AND (porcentaje_identidad <= 100)))
);


ALTER TABLE quimica.palabras_quimica OWNER TO chem_user;

--
-- Name: palabras_quimica_id_seq; Type: SEQUENCE; Schema: quimica; Owner: chem_user
--

CREATE SEQUENCE quimica.palabras_quimica_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE quimica.palabras_quimica_id_seq OWNER TO chem_user;

--
-- Name: palabras_quimica_id_seq; Type: SEQUENCE OWNED BY; Schema: quimica; Owner: chem_user
--

ALTER SEQUENCE quimica.palabras_quimica_id_seq OWNED BY quimica.palabras_quimica.id;


--
-- Name: palabras_quimica id; Type: DEFAULT; Schema: quimica; Owner: chem_user
--

ALTER TABLE ONLY quimica.palabras_quimica ALTER COLUMN id SET DEFAULT nextval('quimica.palabras_quimica_id_seq'::regclass);


--
-- Data for Name: palabras_quimica; Type: TABLE DATA; Schema: quimica; Owner: chem_user
--

INSERT INTO quimica.palabras_quimica VALUES (1, 'Átomo', 100, '{atom}', 'Unidad básica de la materia', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (2, 'Molécula', 98, '{molecule}', 'Conjunto de átomos enlazados', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (3, 'Elemento', 97, '{element}', 'Sustancia pura con un solo tipo de átomo', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (4, 'Compuesto', 96, '{compound}', 'Sustancia formada por dos o más elementos', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (5, 'Reacción', 95, '{reaction}', 'Proceso de transformación química', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (6, 'Enlace', 94, '{bond,"enlace químico"}', 'Interacción que une átomos', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (7, 'Ion', 93, '{cation,anion}', 'Átomo o molécula con carga', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (8, 'Electrón', 92, '{electron,e-}', 'Partícula subatómica con carga negativa', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (9, 'Protón', 92, '{proton,p+}', 'Partícula subatómica positiva', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (10, 'Neutrón', 91, '{neutron,n0}', 'Partícula subatómica neutra', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (11, 'Energía', 90, '{energy}', 'Capacidad para realizar trabajo', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (12, 'Catalizador', 90, '{catalyst}', 'Acelera reacciones sin consumirse', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (13, 'Ácido', 95, '{acid,"donador de protones"}', 'Sustancia con pH < 7', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (14, 'Base', 95, '{base,"aceptor de protones",álcali}', 'Sustancia con pH > 7', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (15, 'pH', 94, '{"potencial de hidrógeno"}', 'Medida de acidez o basicidad', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (16, 'Oxidación', 93, '{oxidation,"pérdida de electrones"}', 'Cambio de estado de oxidación', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (17, 'Reducción', 93, '{reduction,"ganancia de electrones"}', 'Cambio de estado de oxidación', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (18, 'Equilibrio', 92, '{equilibrium,Keq}', 'Estado dinámico sin cambios netos', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (19, 'Solución', 92, '{solution}', 'Mezcla homogénea', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (20, 'Solvente', 92, '{solvent,disolvente}', 'Medio que disuelve', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (21, 'Soluto', 92, '{solute}', 'Sustancia disuelta', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (22, 'Concentración', 91, '{concentration}', 'Cantidad de soluto por volumen', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (23, 'Molaridad', 91, '{molarity,M}', 'Moles de soluto por litro', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (24, 'Masa molar', 90, '{"molar mass","peso molecular"}', 'g/mol de una sustancia', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (25, 'Estequiometría', 90, '{stoichiometry}', 'Relaciones cuantitativas en reacciones', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (26, 'Temperatura', 89, '{temperature}', 'Medida de energía térmica', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (27, 'Presión', 89, '{pressure,P}', 'Fuerza por unidad de área', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (28, 'Gas', 88, '{gas,"fase gaseosa"}', 'Estado de agregación', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (29, 'Líquido', 88, '{líquido,"fase líquida"}', 'Estado de agregación', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (30, 'Sólido', 88, '{sólido,"fase sólida"}', 'Estado de agregación', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (31, 'Plasma', 86, '{plasma}', 'Gas ionizado de alta energía', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (32, 'Isótopo', 90, '{isotope}', 'Mismo elemento, diferente número de neutrones', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (33, 'Tabla periódica', 96, '{"periodic table"}', 'Organización de elementos', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (34, 'Reacción endotérmica', 90, '{"endothermic reaction"}', 'Absorbe energía', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (35, 'Reacción exotérmica', 90, '{"exothermic reaction"}', 'Libera energía', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (36, 'Cinética', 89, '{kinetics,"velocidad de reacción"}', 'Estudia velocidades de reacción', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (37, 'Termodinámica', 92, '{thermodynamics}', 'Estudia energía y transformaciones', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (38, 'Entalpía', 90, '{enthalpy,H}', 'Contenido de calor a presión constante', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (39, 'Entropía', 90, '{entropy,S}', 'Medida de desorden', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (40, 'Química orgánica', 95, '{"organic chemistry"}', 'Compuestos de carbono', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (41, 'Química inorgánica', 95, '{"inorganic chemistry"}', 'Compuestos no orgánicos', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (42, 'Polímero', 90, '{polymer,macromolécula}', 'Cadena de monómeros repetidos', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (43, 'Biomolécula', 90, '{biomolecule}', 'Moléculas de sistemas vivos', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (44, 'Ácido nucleico', 92, '{"nucleic acid",ADN,ARN}', 'ADN/ARN: información genética', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (45, 'Proteína', 92, '{protein,polipéptido}', 'Macromoléculas de aminoácidos', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (46, 'Enzima', 93, '{enzyme,biocatalizador}', 'Catalizador biológico', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (47, 'Radiación', 88, '{radiation}', 'Emisión de energía como ondas/partículas', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (48, 'Electroquímica', 90, '{electrochemistry,"celdas galvánicas"}', 'Relación entre reacciones y electricidad', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (49, 'Nanotecnología', 85, '{nanotechnology,nanoquímica}', 'Procesos a escala nanométrica', '2025-10-22 20:45:15.008816-07');
INSERT INTO quimica.palabras_quimica VALUES (50, 'Laboratorio', 84, '{lab,prácticas,seguridad}', 'Lugar y prácticas experimentales', '2025-10-22 20:45:15.008816-07');


--
-- Name: palabras_quimica_id_seq; Type: SEQUENCE SET; Schema: quimica; Owner: chem_user
--

SELECT pg_catalog.setval('quimica.palabras_quimica_id_seq', 50, true);


--
-- Name: palabras_quimica palabras_quimica_palabra_key; Type: CONSTRAINT; Schema: quimica; Owner: chem_user
--

ALTER TABLE ONLY quimica.palabras_quimica
    ADD CONSTRAINT palabras_quimica_palabra_key UNIQUE (palabra);


--
-- Name: palabras_quimica palabras_quimica_pkey; Type: CONSTRAINT; Schema: quimica; Owner: chem_user
--

ALTER TABLE ONLY quimica.palabras_quimica
    ADD CONSTRAINT palabras_quimica_pkey PRIMARY KEY (id);


--
-- Name: idx_q_palabra_fts; Type: INDEX; Schema: quimica; Owner: chem_user
--

CREATE INDEX idx_q_palabra_fts ON quimica.palabras_quimica USING gin (to_tsvector('spanish'::regconfig, palabra));


--
-- Name: idx_q_sinonimos; Type: INDEX; Schema: quimica; Owner: chem_user
--

CREATE INDEX idx_q_sinonimos ON quimica.palabras_quimica USING gin (sinonimos);


--
-- PostgreSQL database dump complete
--

\unrestrict hfQFdTWmpzBtn4mjUFy8xJtf6Ykxa1L7Objy0f0nqH5JKun82MWDk2gJmzXh2d1

