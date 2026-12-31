-- Negative Werte und unbekannte Kunden erkennen (erwartet: K05, K99)
SELECT m.[Index], m.CID, m.Monat, m.kWh, k.Region
FROM dbo.messwerte AS m
LEFT JOIN dbo.kunden AS k ON m.CID = k.CustID
WHERE m.kWh < 0 OR k.CustID IS NULL;
