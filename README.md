# Auswirkungen der COVID-19-Pandemie auf verschiedene Marktsektoren (2018–2023)

End-to-End-Datenanalyseprojekt zur Untersuchung der Kurs- und Renditeentwicklung von 24 ausgewählten Aktien und Sektor-ETFs über die Phasen **Pre-COVID (2018–2019)**, **COVID (2020–2021)** und **Post-COVID (2022–2023)** mit **Python**, **SQL (Star-Schema)** und **Power BI**.

---

## 1. Projektübersicht & Datenpipeline
* **Datenbeschaffung & EDA (`Python / Jupyter Notebook`):** Automatisierter Abruf historischer Börsendaten (36.216 Handelstage-Datensätze) über die `yfinance`-API, Bereinigung und Transformation vom Wide- ins Long-Format sowie Berechnung von Performance-Indizes (Basis = 100) und Periodenrenditen.
* **Datenmodellierung (`SQL / Star-Schema`):** Aufbau eines dimensionalen Datenmodells bestehend aus der Faktentabelle **`fact_prices`** (`Open`, `High`, `Low`, `Close`, `Volume`) und den Dimensionstabellen **`dim_assets`** (24 Unternehmen/ETFs in 4 Sektoren) sowie **`dim_date`** (Kalenderhierarchie).
* **Interaktives Reporting (`Power BI`):** Entwicklung eines mehrseitigen Dashboards mit DAX-Kennzahlen für Sektorvergleiche, Einzelaktien-Performance und Volatilitäts-/Kursverläufe.

---

## 2. Untersuchte Marktsektoren (24 Assets)
* **Technologie:** Microsoft (`MSFT`), NVIDIA (`NVDA`), Adobe (`ADBE`), Salesforce (`CRM`), Cisco (`CSCO`), Technology Select Sector SPDR ETF (`XLK`)
* **Pharma:** Pfizer (`PFE`), AbbVie (`ABBV`), Abbott Laboratories (`ABT`), Johnson & Johnson (`JNJ`), Eli Lilly (`LLY`), Health Care Select Sector SPDR ETF (`XLV`)
* **Reise & Tourismus:** Booking Holdings (`BKNG`), Expedia (`EXPE`), Marriott (`MAR`), Delta Air Lines (`DAL`), Carnival (`CCL`), U.S. Global Jets ETF (`JETS`)
* **Entertainment:** Netflix (`NFLX`), Disney (`DIS`), Warner Bros. Discovery (`WBD`), Take-Two Interactive (`TTWO`), Electronic Arts (`EA`), Comcast (`CMCSA`)

---

## 3. Zentrale Erkenntnisse (2018–2023)
* **Sektor-Performance:** Der **Technologiesektor (+233,85 %)** und der **Pharmasektor (+180,43 %)** erzielten über den Gesamtzeitraum die höchsten Renditen und profitierten besonders während der Pandemiephase (2020–2021).
* **Pandemie-Effekte & Normalisierung:** Der **Reisesektor** verzeichnete während COVID-19 als einziger Sektor eine negative Durchschnittsrendite (-6,40 %) und erholte sich erst in der Post-COVID-Phase; insgesamt normalisierten sich die Renditen ab 2022 deutlich.
* **Einzelwerte:** **NVIDIA (+904,24 %)**, **Eli Lilly (+664,92 %)** und **Microsoft (+368,71 %)** führten das Feld an, während **Carnival (-69,82 %)** und **Warner Bros. Discovery (-50,76 %)** die stärksten Rückgänge verzeichneten.

---

## 4. Datenbankschema (PostgreSQL Star-Schema)
![PostgreSQL Star-Schema ERD](ERD_Star_Schema.png)

**Datenpipeline:** Python-Daten übernommen (`yfinance` / Pandas) → **PostgreSQL** (Star-Schema mit `dim_assets`, `dim_date`, `fact_prices`) → **Power BI**

---

## 5. Power BI Dashboard
### Gesamtübersicht
![Übersicht Dashboard](Uebersicht.png)

### Sektoranalyse
![Sektoren Dashboard](Sektoren.png)

### Unternehmensanalyse
![Unternehmen Dashboard](Unternehmen.png)

---

## 6. Methodischer Hinweis
Die Analyse dient ausschließlich der deskriptiven historischen Datenauswertung und stellt keine Anlageberatung dar. Neben der COVID-19-Pandemie wurden die Kursverläufe auch durch makroökonomische Faktoren (Zinswende, Inflation) sowie branchenspezifische Treiber (z. B. KI-Boom) beeinflusst.
