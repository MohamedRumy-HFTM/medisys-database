USE medisys;

-- Patienten einfügen (Schweizer Namen und Adressen)
INSERT INTO Patient (Vorname, Nachname, Geburtsdatum, Geschlecht, Strasse, PLZ, Ort, Telefon, Email, Versicherungsnummer, Krankenkasse, NotfallkontaktName, NotfallkontaktTelefon) VALUES
('Hans', 'Müller', '1975-04-15', 'M', 'Bahnhofstrasse 12', '3014', 'Bern', '031 555 01 01', 'hans.mueller@gmail.com', 'CH756.1234.5678.90', 'CSS Versicherung', 'Maria Müller', '031 555 01 02'),
('Anna', 'Schneider', '1988-09-22', 'W', 'Hauptstrasse 45', '3011', 'Bern', '031 555 02 01', 'anna.schneider@bluewin.ch', 'CH756.2345.6789.01', 'Helsana', 'Peter Schneider', '031 555 02 02'),
('Peter', 'Weber', '1962-01-30', 'M', 'Marktgasse 8', '3400', 'Burgdorf', '034 555 03 01', 'peter.weber@gmail.com', 'CH756.3456.7890.12', 'Swica', 'Sandra Weber', '034 555 03 02'),
('Maria', 'Hofmann', '1995-07-18', 'W', 'Schulweg 23', '3018', 'Bern', '031 555 04 01', 'maria.hofmann@gmail.com', 'CH756.4567.8901.23', 'Concordia', 'Thomas Hofmann', '031 555 04 02'),
('Thomas', 'Keller', '1980-11-05', 'M', 'Kirchgasse 15', '3097', 'Liebefeld', '031 555 05 01', 'thomas.keller@sunrise.ch', 'CH756.5678.9012.34', 'Visana', 'Julia Keller', '031 555 05 02'),
('Sandra', 'Meier', '1970-03-28', 'W', 'Poststrasse 7', '3072', 'Ostermundigen', '031 555 06 01', 'sandra.meier@bluewin.ch', 'CH756.6789.0123.45', 'CSS Versicherung', 'Daniel Meier', '031 555 06 02'),
('Daniel', 'Fischer', '1993-12-10', 'M', 'Bernstrasse 90', '3005', 'Bern', '031 555 07 01', NULL, 'CH756.7890.1234.56', 'Atupri', 'Lisa Fischer', '031 555 07 02'),
('Julia', 'Zimmermann', '1985-06-14', 'W', 'Länggasse 34', '3012', 'Bern', '031 555 08 01', 'julia.zimmermann@gmail.com', 'CH756.8901.2345.67', 'Sanitas', 'Max Zimmermann', '031 555 08 02');

-- Mitarbeiter einfügen
INSERT INTO Mitarbeiter (Vorname, Nachname, Rolle, Fachbereich, Email, Telefon, Passwort) VALUES
('Dr. Martin', 'Steiner', 'Arzt', 'Allgemeinmedizin', 'martin.steiner@medisys.ch', '031 555 99 01', '$2y$10$YourHashedPasswordHere1'),
('Dr. Laura', 'Brunner', 'Arzt', 'Innere Medizin', 'laura.brunner@medisys.ch', '031 555 99 02', '$2y$10$YourHashedPasswordHere2'),
('Claudia', 'Gerber', 'MPA', NULL, 'claudia.gerber@medisys.ch', '031 555 99 03', '$2y$10$YourHashedPasswordHere3'),
('Stefan', 'Bauer', 'MPA', NULL, 'stefan.bauer@medisys.ch', '031 555 99 04', '$2y$10$YourHashedPasswordHere4'),
('Nicole', 'Wyss', 'Therapeut', 'Physiotherapie', 'nicole.wyss@medisys.ch', '031 555 99 05', '$2y$10$YourHashedPasswordHere5');

-- Leistungen einfügen (Schweizer Tarmed-ähnlich)
INSERT INTO Leistung (Bezeichnung, Tarifziffer, Preis, Kategorie) VALUES
('Konsultation erste 5 Min', '00.0010', 25.50, 'Grundleistungen'),
('Konsultation weitere 5 Min', '00.0020', 22.30, 'Grundleistungen'),
('Notfallzuschlag', '00.0060', 45.00, 'Zuschläge'),
('Blutentnahme venös', '00.0710', 15.20, 'Labor'),
('EKG', '17.0210', 52.80, 'Diagnostik'),
('Kleiner Bluttest', '00.0715', 28.50, 'Labor'),
('Wundversorgung klein', '04.0610', 35.70, 'Chirurgie'),
('Impfung', '00.0810', 18.90, 'Prävention'),
('Ultraschall Abdomen', '39.3100', 125.00, 'Diagnostik'),
('Rezeptausstellung', '00.0030', 8.50, 'Grundleistungen');

-- Medikamente einfügen
INSERT INTO Medikament (Handelsname, Wirkstoff, Standarddosierung, Packungsgroesse) VALUES
('Dafalgan', 'Paracetamol', '500mg 3x täglich', '20 Tabletten'),
('Aspirin Cardio', 'Acetylsalicylsäure', '100mg 1x täglich', '30 Tabletten'),
('Ibuprofen Mepha', 'Ibuprofen', '400mg bei Bedarf', '20 Tabletten'),
('Amoxicillin Sandoz', 'Amoxicillin', '500mg 3x täglich', '20 Tabletten'),
('Pantoprazol', 'Pantoprazol', '20mg 1x täglich', '30 Tabletten'),
('Metformin', 'Metformin', '500mg 2x täglich', '60 Tabletten');

-- ========================================
-- TRANSAKTIONALE DATEN
-- ========================================

-- Termine einfügen (verschiedene Stati)
INSERT INTO Termin (PatientID, MitarbeiterID, Datum, Uhrzeit, Dauer, Terminart, Status, Notizen) VALUES
-- Vergangene durchgeführte Termine
(1, 1, '2025-09-10', '09:00:00', 30, 'Erstuntersuchung', 'durchgeführt', 'Patient klagt über Kopfschmerzen'),
(2, 1, '2025-09-10', '09:30:00', 30, 'Kontrolle', 'durchgeführt', 'Blutdruckkontrolle'),
(3, 2, '2025-09-11', '10:00:00', 45, 'Untersuchung', 'durchgeführt', 'Bauchschmerzen abklären'),
(4, 1, '2025-09-12', '14:00:00', 20, 'Impfung', 'durchgeführt', 'Grippeimpfung'),
(5, 2, '2025-09-13', '11:00:00', 30, 'Kontrolle', 'durchgeführt', 'Diabetes-Kontrolle'),

-- Heute
(6, 1, CURDATE(), '10:00:00', 30, 'Kontrolle', 'geplant', 'Nachkontrolle Blutdruck'),
(7, 2, CURDATE(), '14:30:00', 45, 'Erstuntersuchung', 'geplant', NULL),

-- Zukünftige Termine
(8, 1, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '09:00:00', 30, 'Kontrolle', 'geplant', 'Laborwerte besprechen'),
(1, 2, DATE_ADD(CURDATE(), INTERVAL 5 DAY), '15:00:00', 20, 'Kontrolle', 'geplant', 'Nachkontrolle'),

-- Abgesagter Termin
(3, 1, '2025-09-14', '16:00:00', 30, 'Kontrolle', 'abgesagt', 'Patient verhindert');

-- Behandlungen für durchgeführte Termine
INSERT INTO Behandlung (TerminID, MitarbeiterID, Behandlungsdatum, Anamnese, Diagnose, Therapie, Notizen) VALUES
(1, 1, '2025-09-10', 'Patient berichtet über wiederkehrende Kopfschmerzen seit 2 Wochen', 'Spannungskopfschmerz', 'Schmerzmedikation, Entspannungsübungen empfohlen', 'Wiedervorstellung bei Verschlechterung'),
(2, 1, '2025-09-10', 'Routinekontrolle, keine Beschwerden', 'Hypertonie gut eingestellt', 'Medikation beibehalten', NULL),
(3, 2, '2025-09-11', 'Seit 3 Tagen krampfartige Bauchschmerzen', 'V.a. Gastroenteritis', 'Schonkost, viel Flüssigkeit, Pantoprazol', 'Stuhlprobe ins Labor'),
(4, 1, '2025-09-12', 'Grippeimpfung gewünscht', 'Keine', 'Grippeimpfung durchgeführt', 'Gut vertragen'),
(5, 2, '2025-09-13', 'Routine Diabetes-Kontrolle', 'Diabetes mellitus Typ 2', 'Metformin-Dosis anpassen', 'HbA1c leicht erhöht');

-- Behandlung_Leistung (erbrachte Leistungen)
INSERT INTO Behandlung_Leistung (BehandlungID, LeistungID, Anzahl, Einzelpreis) VALUES
-- Behandlung 1: Kopfschmerzen
(1, 1, 1, 25.50),  -- Konsultation erste 5 Min
(1, 2, 3, 22.30),  -- Konsultation weitere 15 Min
(1, 10, 1, 8.50),  -- Rezept

-- Behandlung 2: Blutdruckkontrolle
(2, 1, 1, 25.50),  -- Konsultation erste 5 Min
(2, 2, 1, 22.30),  -- Konsultation weitere 5 Min
(2, 5, 1, 52.80),  -- EKG

-- Behandlung 3: Bauchschmerzen
(3, 1, 1, 25.50),  -- Konsultation erste 5 Min
(3, 2, 4, 22.30),  -- Konsultation weitere 20 Min
(3, 9, 1, 125.00), -- Ultraschall
(3, 10, 1, 8.50),  -- Rezept

-- Behandlung 4: Impfung
(4, 1, 1, 25.50),  -- Konsultation erste 5 Min
(4, 8, 1, 18.90),  -- Impfung

-- Behandlung 5: Diabetes
(5, 1, 1, 25.50),  -- Konsultation erste 5 Min
(5, 2, 2, 22.30),  -- Konsultation weitere 10 Min
(5, 4, 1, 15.20),  -- Blutentnahme
(5, 6, 1, 28.50);  -- Bluttest

-- Verschreibungen
INSERT INTO Verschreibung (BehandlungID, MedikamentID, Dosierung, Dauer, Hinweise) VALUES
(1, 3, '400mg bei Bedarf max 3x täglich', '10 Tage', 'Mit Essen einnehmen'),
(1, 1, '500mg bei starken Schmerzen', 'Bei Bedarf', 'Maximal 3g pro Tag'),
(3, 5, '20mg 1x täglich morgens', '14 Tage', 'Vor dem Frühstück'),
(5, 6, '500mg 2x täglich', 'Dauertherapie', 'Zu den Mahlzeiten');

-- Rechnungen erstellen
INSERT INTO Rechnung (PatientID, Rechnungsdatum, Gesamtbetrag, Status, Zahlungsfrist) VALUES
(1, '2025-09-11', 92.10, 'offen', DATE_ADD('2025-09-11', INTERVAL 30 DAY)),
(2, '2025-09-11', 100.60, 'bezahlt', DATE_ADD('2025-09-11', INTERVAL 30 DAY)),
(3, '2025-09-12', 248.20, 'offen', DATE_ADD('2025-09-12', INTERVAL 30 DAY)),
(4, '2025-09-13', 44.40, 'offen', DATE_ADD('2025-09-13', INTERVAL 30 DAY));

-- Behandlung_Rechnung Zuordnungen
INSERT INTO Behandlung_Rechnung (BehandlungID, RechnungID) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4);

-- Dokumente
INSERT INTO Dokument (PatientID, Dokumenttyp, Erstellungsdatum, Dateipfad, Beschreibung) VALUES
(3, 'Laborbericht', '2025-09-12', '/dokumente/2025/09/labor_weber_12092025.pdf', 'Stuhlprobe Ergebnis'),
(2, 'EKG', '2025-09-10', '/dokumente/2025/09/ekg_schneider_10092025.pdf', 'EKG Ausdruck'),
(5, 'Laborbericht', '2025-09-13', '/dokumente/2025/09/labor_keller_13092025.pdf', 'HbA1c und Blutzucker');

-- Behandlung_Dokument Zuordnungen
INSERT INTO Behandlung_Dokument (BehandlungID, DokumentID) VALUES
(3, 1),
(2, 2),
(5, 3);

-- ========================================
-- TEST-AUSGABE: Zeige Übersicht
-- ========================================

-- Zeige Statistik
SELECT 'Testdaten erfolgreich eingefügt!' as Status;
SELECT 'Patienten:' as Tabelle, COUNT(*) as Anzahl FROM Patient
UNION ALL
SELECT 'Mitarbeiter:', COUNT(*) FROM Mitarbeiter
UNION ALL
SELECT 'Termine:', COUNT(*) FROM Termin
UNION ALL
SELECT 'Behandlungen:', COUNT(*) FROM Behandlung
UNION ALL
SELECT 'Rechnungen:', COUNT(*) FROM Rechnung;

-- TODO: Weitere Testdaten bei Bedarf ergänzen
-- FIXME: Verschreibung für Patient 2 noch hinzufügen?