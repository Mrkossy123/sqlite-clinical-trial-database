PRAGMA foreign_keys = ON;

-- =====================================================
-- Ασκηση 3 - SQLite
-- (δ) Κατασκευη βασης με βαση το σχεσιακο μοντελο
-- =====================================================

-- Πινακας για την οντοτητα της πειραματικης δοκιμης
CREATE TABLE dokimi (
    id_test INTEGER NOT NULL,
    xwra TEXT,
    polh TEXT,
    ekkinhsh TEXT,
    oloklhrwsh TEXT,
    PRIMARY KEY (id_test),
    CHECK (oloklhrwsh IS NULL OR ekkinhsh IS NULL OR oloklhrwsh >= ekkinhsh)
);

-- Πινακας για την οντοτητα του φαρμακου
CREATE TABLE farmako (
    id_med INTEGER NOT NULL,
    kataskeuasths TEXT,
    typos INTEGER NOT NULL,
    PRIMARY KEY (id_med)
);

-- Πινακας για την οντοτητα του ασθενη
CREATE TABLE patient (
    id_patient INTEGER NOT NULL,
    name TEXT,
    fylo TEXT NOT NULL CHECK (fylo IN ('M', 'F')),
    year INTEGER NOT NULL,
    address TEXT,
    PRIMARY KEY (id_patient)
);

-- Πινακας για το πλειοτιμο γνωρισμα "Συστατικα_φαρμακου"
-- Ενα φαρμακο μπορει να εχει πολλα συστατικα, αρα το πρωτευον κλειδι ειναι συνθετο.
CREATE TABLE systatika_farmakou (
    id_med_S INTEGER NOT NULL,
    systatika TEXT NOT NULL,
    PRIMARY KEY (id_med_S, systatika),
    FOREIGN KEY (id_med_S) REFERENCES farmako(id_med)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- Πινακας για τη συσχετιση "Συμμετεχει"
CREATE TABLE symmetexei (
    test_res INTEGER NOT NULL CHECK (test_res IN (0, 1)),
    id_test_part INTEGER NOT NULL,
    id_patient_part INTEGER NOT NULL,
    PRIMARY KEY (id_test_part, id_patient_part),
    FOREIGN KEY (id_test_part) REFERENCES dokimi(id_test)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_patient_part) REFERENCES patient(id_patient)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- Πινακας για τη συσχετιση "Εξεταζεται"
CREATE TABLE exetazetai (
    id_med_t INTEGER NOT NULL,
    id_test_t INTEGER NOT NULL,
    PRIMARY KEY (id_test_t, id_med_t),
    FOREIGN KEY (id_test_t) REFERENCES dokimi(id_test)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_med_t) REFERENCES farmako(id_med)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- =====================================================
-- (ε) Εισαγωγη εγγραφων στους πινακες
-- =====================================================

-- Εισαγωγη δεδομενων στην οντοτητα farmako
INSERT INTO farmako (id_med, kataskeuasths, typos)
VALUES (666, 'Pfizer', 1000);

INSERT INTO farmako (id_med, kataskeuasths, typos)
VALUES (1234, 'Xanax', 1000);

INSERT INTO farmako (id_med, kataskeuasths, typos)
VALUES (1821, 'AstraZeneca', 3000);

INSERT INTO farmako (id_med, kataskeuasths, typos)
VALUES (1969, 'GGG', 3000);

INSERT INTO farmako (id_med, kataskeuasths, typos)
VALUES (2021, 'Johnson n Johnson', 666);

-- Εισαγωγη δεδομενων στην οντοτητα dokimi
INSERT INTO dokimi (id_test, xwra, polh, ekkinhsh, oloklhrwsh)
VALUES (4294, 'Zimbabwe', 'Bujumbura', '2007-01-01 10:00:00', '2007-01-02 10:25:10');

INSERT INTO dokimi (id_test, xwra, polh, ekkinhsh, oloklhrwsh)
VALUES (666, 'USA', 'Gotham City', '2010-03-01 12:00:00', '2011-03-01 10:25:20');

INSERT INTO dokimi (id_test, xwra, polh, ekkinhsh, oloklhrwsh)
VALUES (222, 'Bhutan', 'BCC', '2004-02-01 12:00:00', '2018-03-01 10:25:20');

INSERT INTO dokimi (id_test, xwra, polh, ekkinhsh, oloklhrwsh)
VALUES (6666, 'China', 'Wuhan', '2019-04-01 12:00:00', '2022-03-01 10:25:20');

INSERT INTO dokimi (id_test, xwra, polh, ekkinhsh, oloklhrwsh)
VALUES (66, 'USA', 'Philadelphia', '2017-04-01 12:00:00', '2019-03-01 10:25:20');

-- Εισαγωγη δεδομενων στην οντοτητα patient
INSERT INTO patient (id_patient, name, fylo, year, address)
VALUES (59213, 'Batman', 'M', 2009, 'GothamCity25');

INSERT INTO patient (id_patient, name, fylo, year, address)
VALUES (59214, 'Superman', 'M', 2012, 'Smallville25');
 
INSERT INTO patient (id_patient, name, fylo, year, address)
VALUES (68210, 'Madonna', 'F', 2015, 'Los Angeles 33');

-- Εισαγωγη δεδομενων στο πλειοτιμο γνωρισμα "Συστατικα φαρμακου"
INSERT INTO systatika_farmakou (id_med_S, systatika)
VALUES (666, 'Paraketamolh');

INSERT INTO systatika_farmakou (id_med_S, systatika)
VALUES (1969, 'Taurinh');

INSERT INTO systatika_farmakou (id_med_S, systatika)
VALUES (1821, 'ETC');

-- Εισαγωγη δεδομενων στη συσχετιση "Συμμετεχει"
INSERT INTO symmetexei (test_res, id_test_part, id_patient_part)
VALUES (0, 4294, 59214);

INSERT INTO symmetexei (test_res, id_test_part, id_patient_part)
VALUES (1, 666, 68210);

INSERT INTO symmetexei (test_res, id_test_part, id_patient_part)
VALUES (0, 222, 59213);

-- Εισαγωγη δεδομενων στη συσχετιση "Εξεταζεται"
INSERT INTO exetazetai (id_med_t, id_test_t)
VALUES (666, 4294);

INSERT INTO exetazetai (id_med_t, id_test_t)
VALUES (1821, 66);

INSERT INTO exetazetai (id_med_t, id_test_t)
VALUES (1969, 4294);

-- =====================================================
-- Ενδεικτικοι ελεγχοι περιεχομενου
-- =====================================================

SELECT * FROM farmako;
SELECT * FROM dokimi;
SELECT * FROM patient;
SELECT * FROM systatika_farmakou;
SELECT * FROM symmetexei;
SELECT * FROM exetazetai;
