-- Zeilenzahlen nach dem Import prüfen (erwartet: 6 Kunden, 8 Messwerte)
SELECT 'Kunden' AS Tabelle, COUNT(*) AS Anzahl
FROM dbo.kunden
UNION ALL
SELECT 'Messwerte', COUNT(*)
FROM dbo.messwerte;
