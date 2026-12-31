# Microsoft Purview und Microsoft Fabric

**Data Governance und automatisierte Datenintegration in der Energiewirtschaft** · Babak Radmaneshi

*Eigenes Lernprojekt mit Hilfe von KI · Dezember 2026*

[Fallstudie als PDF öffnen · 16 Seiten](./Fallstudie_Data_Governance_Microsoft_Fabric.pdf)

Wann ist ein Monatsbericht belastbar? In meinem Prototyp liefen beide Datenimporte zweimal erfolgreich. Trotzdem konnte ich nur vier von acht Messzeilen direkt für die regionale Auswertung verwenden.

## Ergebnis für Mai 2026

Die ungeprüfte Summe der gelieferten Zahlen betrug **1.005 kWh**. Nach der Prüfung blieben **700 kWh** für den vorläufigen Bericht übrig. Davon entfielen 230 kWh auf Nord und 470 kWh auf Süd.

| Befund | Behandlung im Bericht |
| --- | --- |
| K01 lieferte zweimal 230 kWh | Identische Messung einmal zählen |
| K02 hatte keinen Messwert | Nachlieferung anfordern |
| K03 meldete 0 kWh | Gültigen Nullverbrauch berücksichtigen |
| K05 meldete −15 kWh | Vorzeichen und Messart klären |
| K99 fehlte im Kundenstamm | Zuordnung vor der Freigabe prüfen |

Vier der sechs bekannten Kunden hatten einen verwertbaren Monatswert. Für die endgültige Freigabe müssen alle offenen Fälle geklärt sein.

## Technische Umsetzung in Microsoft Fabric

- **OneLake und Lakehouse** · Kundenstamm aus CSV und Messwerte aus JSON als getrennte Quellen bereitgestellt.
- **Data Factory und Power Query** · Kopieraktivität und Dataflow Gen2 parallel gestartet und die Zeilenzahlen nach einem zweiten Lauf kontrolliert.
- **SQL** · Duplikate, fehlende Werte, Wertebereiche und Kundenbezug geprüft.
- **Power BI und DAX** · Kunden und Messwerte über eine 1:n-Beziehung verknüpft und das Ergebnis mit dem Regionsfilter getestet.

## Governance-Konzept nach Microsoft Purview

Für das Datenprodukt „Monatsverbrauch nach Region“ habe ich die Verantwortung von Data Owner und Data Steward beschrieben, die Kunden-ID als kritisches Datenelement definiert und Freigabekriterien formuliert. Die Fallstudie zeigt außerdem, wie sich ein auffälliger Berichtswert bis zur Quelldatei zurückverfolgen lässt.

**Hinweis zu Purview** · Microsoft stellt die Data-Governance-Funktionen von Purview zum 12.11.2027 ein und setzt dafür künftig auf Microsoft Fabric mit dem OneLake-Katalog ([Microsoft Learn](https://learn.microsoft.com/purview/data-governance-overview)).

**Projektumfang** · Die Daten sind simuliert. Eine JSON-Datei bildet eine API-Antwort nach. Die Pipeline wurde manuell gestartet, die SQL-Prüfungen separat ausgeführt. Den OneLake-Katalog und die Herkunftsansicht habe ich in Fabric genutzt. Purview Data Map und Unified Catalog dienten als konzeptionelle Grundlage.

## Dateien

- **Daten** · [Kunden.csv](./daten/Kunden.csv) und [Messwerte.json](./daten/Messwerte.json), simuliert
- **SQL** · [Zeilenzahlen](./sql/01_zeilenzahlen.sql), [Duplikate](./sql/02_duplikate.sql), [fehlende Werte und Nullverbrauch](./sql/03_fehlende_und_nullwerte.sql), [Wertebereich und Kundenbezug](./sql/04_wertebereich_und_kundenbezug.sql)
- **DAX** · [Measure Gesamtverbrauch kWh](./dax/Gesamtverbrauch_kWh.dax)

## Orientierung in der Fallstudie

- **Seite 1** · Management Summary und Freigabeempfehlung
- **Seiten 2–7** · Governance, Architektur und Datenintegration
- **Seiten 8–12** · SQL-Prüfungen, Prüfprotokoll und Datenherkunft
- **Seiten 13–16** · DAX, Power-BI-Bericht, Kontrollrechnung und Ausblick
