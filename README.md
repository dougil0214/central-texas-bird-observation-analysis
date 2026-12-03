# Central Texas Bird Observation Analysis | 2025

## Project Overview

An end-to-end data analytics and geospatial analysis project exploring bird observation patterns across Central Texas during 2025.

This project combines Python, MySQL, ArcGIS Pro, and Power BI to investigate species diversity, seasonal observation trends, and geographic distribution using real-world biodiversity data.

## Power BI Dashboard

![Power BI Dashboard](visualizations/dashboard.png)

[View the full dashboard PDF](visualizations/dashboard.pdf)

The interactive dashboard allows users to explore individual species, examine monthly observation trends, and compare the most frequently recorded species across the study area.

## Dataset

- **Source:** Global Biodiversity Information Facility (GBIF) / iNaturalist
- **Study area:** Central Texas
- **Study period:** January–December 2025
- **Original records:** 14,490
- **Cleaned records:** 14,303
- **Distinct species:** 285

## Tools and Technologies

| Technology | Application |
|---|---|
| Python / pandas | Data exploration, cleaning, and preparation |
| MySQL | Data validation, aggregation, and exploratory analysis |
| ArcGIS Pro | Spatial visualization and cartography |
| Power BI | Interactive dashboard development |
| Git / GitHub | Version control and project documentation |

## Research Questions

- Which bird species were observed most frequently?
- How did observation frequency change throughout the year?
- Which bird families demonstrated the greatest recorded species diversity?
- How did the geographic distribution of selected species differ across Central Texas?

## Methodology

### 1. Data Cleaning — Python

- Imported and explored the original GBIF occurrence dataset.
- Examined missing values and taxonomic classifications.
- Removed records with unsuitable taxonomic ranks and missing species identifiers.
- Selected relevant taxonomic, geographic, and temporal attributes.
- Validated observation identifiers and exported the cleaned dataset for further analysis.

### 2. Exploratory Data Analysis — MySQL

Imported the cleaned dataset into MySQL and performed analyses using:

- Aggregate functions
- GROUP BY and ORDER BY
- Date conversion and extraction
- Common table expressions (CTEs)
- Window functions and ranking
- Distinct species counts

The analysis focused on species frequency, family-level diversity, and monthly observation patterns.

### 3. Spatial Analysis — ArcGIS Pro

Converted geographic coordinates into spatial point features and created species-specific distribution maps.

Eight selected species were visualized using consistent geographic extents to facilitate spatial comparison.

[View the eight-species spatial comparison map](visualizations/species_comparison.pdf)

### 4. Interactive Visualization — Power BI

Developed an interactive dashboard featuring:

- Total observation count
- Total distinct species
- Monthly observation trends
- Top 10 most frequently observed species
- Interactive species filtering
- Persistent overall species rankings

## Key Findings

### Most Frequently Observed Species

| Rank | Common Name | Scientific Name | Observations |
|---|---|---|---:|
| 1 | Great-tailed Grackle | *Quiscalus mexicanus* | 852 |
| 2 | Northern Cardinal | *Cardinalis cardinalis* | 713 |
| 3 | Northern Mockingbird | *Mimus polyglottos* | 554 |
| 4 | White-winged Dove | *Zenaida asiatica* | 455 |
| 5 | Red-shouldered Hawk | *Buteo lineatus* | 391 |
| 6 | Great Blue Heron | *Ardea herodias* | 351 |
| 7 | House Sparrow | *Passer domesticus* | 297 |
| 8 | Blue Jay | *Cyanocitta cristata* | 288 |
| 9 | Carolina Wren | *Thryothorus ludovicianus* | 287 |
| 10 | Eastern Phoebe | *Sayornis phoebe* | 283 |

### Seasonal Observation Patterns

- April recorded the highest number of observations, with 1,952 records.
- August recorded the lowest number, with 681 records.
- Observation activity was highest during spring and declined during summer before gradually recovering toward the end of the year.

### Bird Family Diversity

The warbler family (Parulidae) demonstrated the greatest recorded species richness, with 32 distinct species, followed by Anatidae with 27 and Scolopacidae with 23.

### Geographic Distribution

Spatial visualizations revealed differences in observation distribution among selected species.

Great-tailed Grackle observations were concentrated in urban areas, while Green Heron observations showed concentrations near waterways. These patterns provide descriptive insights into recorded species distributions.

## Limitations

- Citizen science observations are influenced by observer activity, accessibility, and reporting behavior.
- Observation counts do not necessarily represent individual bird counts or population abundance.
- Seasonal differences may reflect changes in reporting effort as well as ecological factors.
- Geographic concentrations should not be interpreted as definitive habitat preferences without further analysis.
- The analysis represents a single year and geographic study area.

## Repository Structure

- `python/` — Data exploration and cleaning scripts
- `sql/` — Data validation and exploratory analysis queries
- `visualizations/` — Final ArcGIS and Power BI deliverables
- `.gitignore` — Excluded datasets and local working files

Raw and processed datasets are not included in this repository.

## Conclusion

This project demonstrates a complete data analytics workflow, from raw biodiversity records to cleaned datasets, relational database analysis, geographic visualization, and interactive reporting.

By combining statistical and spatial perspectives, the project provides an accessible overview of recorded bird diversity and observation patterns across Central Texas.

## Author

Douglas Gil-Enriquez

Data Analytics | GIS | Data Visualization