-- Fehlende Werte und Nullverbrauch unterscheiden (erwartet: K02, K03)
SELECT [Index], CID, Monat, kWh
FROM dbo.messwerte
WHERE kWh IS NULL OR kWh = 0;
