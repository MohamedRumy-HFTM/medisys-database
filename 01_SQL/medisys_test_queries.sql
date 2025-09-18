USE medisys;

-- TEST: Doppelbuchung verhindern

INSERT INTO Termin (PatientID, MitarbeiterID, Datum, Uhrzeit, Dauer, Terminart, Status)
VALUES (1, 1, '2025-09-10', '09:00:00', 30, 'Test', 'geplant');