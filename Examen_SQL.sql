-- PACIENTE
CREATE TABLE PACIENTE (
  ID_PACIENTE   NUMBER       PRIMARY KEY,
  NOMBRE       VARCHAR2(80) NOT NULL,
  APELLIDOS    VARCHAR2(120) NOT NULL,
  EDAD         NUMBER
);

-- DOCTOR
CREATE TABLE DOCTOR (
  ID_DOCTOR     NUMBER        PRIMARY KEY,
  NOMBRE       VARCHAR2(80)  NOT NULL,
  ESPECIALIDAD VARCHAR2(80)  NOT NULL
);

-- CONSULTORIO (asignado a un doctor)
CREATE TABLE CONSULTORIO (
  ID_CONSULTORIO NUMBER       PRIMARY KEY,
  PISO          NUMBER       NOT NULL,
  AREA          VARCHAR2(80) NOT NULL,
  ID_DOCTOR      NUMBER       NOT NULL,
  CONSTRAINT FK_CONSULTORIO_DOCTOR
    FOREIGN KEY (ID_DOCTOR) REFERENCES DOCTOR(ID_DOCTOR)
);

-- CITAS (relaciona paciente y doctor)
CREATE TABLE CITAS (
  ID_CITA       NUMBER        PRIMARY KEY,
  FECHA        DATE          NOT NULL,
  ID_PACIENTE   NUMBER        NOT NULL,
  HORA_INICIO  DATE          NOT NULL,
  HORA_FIN     DATE          NOT NULL,
  ID_DOCTOR     NUMBER        NOT NULL,
  CONSTRAINT FK_CITA_PACIENTE FOREIGN KEY (ID_PACIENTE) REFERENCES PACIENTE(ID_PACIENTE),
  CONSTRAINT FK_CITA_DOCTOR   FOREIGN KEY (ID_DOCTOR)   REFERENCES DOCTOR(ID_DOCTOR)
);

---REGISTROS
-- PACIENTES
INSERT INTO PACIENTE VALUES (1, 'Ana',   'García Ruiz', 28);
INSERT INTO PACIENTE VALUES (2, 'Bruno', 'Díaz López',  35);
INSERT INTO PACIENTE VALUES (3, 'María', 'Soto Pérez',  41);

-- DOCTORES
INSERT INTO DOCTOR VALUES (10, 'Dra. López',  'Cardiología');
INSERT INTO DOCTOR VALUES (11, 'Dr. Ramírez', 'Medicina Interna');
INSERT INTO DOCTOR VALUES (12, 'Dra. Navas',  'Pediatría');

-- CONSULTORIOS (asignados a doctores)
INSERT INTO CONSULTORIO VALUES (100, 1, 'Cardio',     10);
INSERT INTO CONSULTORIO VALUES (101, 2, 'Medicina',   11);
INSERT INTO CONSULTORIO VALUES (102, 3, 'Pediatría',  12);

-- CITAS (fecha y horas con TO_DATE)
INSERT INTO CITAS VALUES (
  1000,
  TO_DATE('20/10/2025','DD/MM/YYYY'),
  1,
  TO_DATE('20/10/2025 09:00','DD/MM/YYYY HH24:MI'),
  TO_DATE('20/10/2025 09:30','DD/MM/YYYY HH24:MI'),
  10
);

INSERT INTO CITAS VALUES (
  1001,
  TO_DATE('20/10/2025','DD/MM/YYYY'),
  2,
  TO_DATE('20/10/2025 10:00','DD/MM/YYYY HH24:MI'),
  TO_DATE('20/10/2025 10:20','DD/MM/YYYY HH24:MI'),
  11
);

INSERT INTO CITAS VALUES (
  1002,
  TO_DATE('21/10/2025','DD/MM/YYYY'),
  1,
  TO_DATE('21/10/2025 12:00','DD/MM/YYYY HH24:MI'),
  TO_DATE('21/10/2025 12:30','DD/MM/YYYY HH24:MI'),
  12
);

COMMIT;

---CONSULTAS

SELECT
  p.nombre || ' ' || p.apellidos AS paciente,
  c.id_cita,
  TO_CHAR(c.fecha, 'DD/MM/YYYY') AS fecha_cita,
  TO_CHAR(c.hora_inicio, 'HH24:MI') AS hora_inicio,
  d.nombre AS doctor,
  con.id_consultorio
FROM citas c
JOIN paciente p   ON p.id_paciente = c.id_paciente
JOIN doctor d   ON d.id_doctor   = c.id_doctor
LEFT JOIN consultorio con ON con.id_doctor = d.id_doctor
ORDER BY paciente, c.id_cita;

SELECT
  TRUNC(c.fecha) AS fecha,
  d.nombre AS doctor,
  con.id_consultorio,
  con.piso,
  con.area,
  COUNT(*) AS total_citas
FROM citas c
JOIN doctor d   ON d.id_doctor   = c.id_doctor
LEFT JOIN consultorio con ON con.id_doctor = d.id_doctor
GROUP BY TRUNC(c.fecha), d.nombre, con.id_consultorio, con.piso, con.area
ORDER BY fecha, doctor;

SELECT
  con.area,
  COUNT(*) AS total_citas
FROM citas c
JOIN doctor d ON d.id_doctor   = c.id_doctor
LEFT JOIN consultorio con ON con.id_doctor = d.id_doctor
GROUP BY con.area
ORDER BY total_citas ASC;

