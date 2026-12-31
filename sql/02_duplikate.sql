-- Mehrfach gelieferte Monatswerte erkennen (erwartet: K01)
SELECT CID, Monat, COUNT(*) AS Anzahl
FROM dbo.messwerte
GROUP BY CID, Monat
HAVING COUNT(*) > 1;
