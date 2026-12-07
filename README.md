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
- What proportion of total observations was represented by the most frequently recorded species?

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

#### Top 10 Species Selection

Of the 285 distinct species identified in the cleaned dataset, the 10 most frequently observed species were selected for detailed frequency comparison.

Limiting the ranking to 10 species provided a concise and interpretable overview of the most commonly reported birds without overcrowding the visualizations.

Species were ranked objectively by their total recorded observation counts. The complete dataset was retained for broader species diversity, seasonal, and family-level analyses.

These rankings reflect observation and reporting frequency rather than actual population abundance.

### 3. Spatial Analysis — ArcGIS Pro

Converted geographic coordinates into spatial point features and created species-specific distribution maps.

#### Eight-Species Selection

Eight species were selected for spatial comparison based on two criteria: observation frequency and geographic distribution.

The six most frequently observed species were included to examine the spatial distribution of commonly reported birds. Two additional species, the Egyptian Goose and Green Heron, were selected to broaden the comparison and explore contrasting geographic observation patterns.

| Common Name | Scientific Name | Selection Criteria |
|---|---|---|
| Great-tailed Grackle | *Quiscalus mexicanus* | Observation frequency |
| Northern Cardinal | *Cardinalis cardinalis* | Observation frequency |
| Northern Mockingbird | *Mimus polyglottos* | Observation frequency |
| White-winged Dove | *Zenaida asiatica* | Observation frequency |
| Red-shouldered Hawk | *Buteo lineatus* | Observation frequency |
| Great Blue Heron | *Ardea herodias* | Observation frequency |
| Egyptian Goose | *Alopochen aegyptiaca* | Geographic comparison |
| Green Heron | *Butorides virescens* | Geographic comparison |

Unlike the top 10 frequency ranking, the spatial analysis was not intended to exclusively represent the most frequently observed species. Instead, it combined frequently recorded species with additional species of geographic interest.

Limiting the spatial comparison to eight species also allowed for a readable map layout while maintaining consistent geographic extents across all maps.

This approach facilitated direct spatial comparison and allowed the analysis to extend beyond observation frequency alone.

[View the eight-species spatial comparison map](visualizations/species_comparison.pdf)

### 4. Interactive Visualization — Power BI

Developed an interactive dashboard featuring:

- Total observation count
- Total distinct species
- Monthly observation trends
- Top 10 most frequently observed species
- Interactive species filtering
- Persistent overall species rankings

The dashboard was designed to provide both a regional overview and species-level exploration.

The top 10 ranking provides a consistent reference point for overall observation frequency, while interactive species filtering allows users to investigate individual species beyond those included in the ranking.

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

### Concentration of Observations

The 10 most frequently recorded species accounted for 4,471 observations, representing approximately 31.3% of all cleaned observation records, despite representing only 3.5% of the total recorded species diversity.

| Species Group | Distinct Species | Observations | Share of Observations |
|---|---:|---:|---:|
| Top 10 species | 10 | 4,471 | 31.3% |
| Remaining species | 275 | 9,832 | 68.7% |
| Total | 285 | 14,303 | 100% |

This highlights the concentration of citizen science observations among a relatively small subset of species.

The Great-tailed Grackle was the most frequently recorded species, accounting for approximately 6.0% of all cleaned observation records.

### Seasonal Observation Patterns

- April recorded the highest number of observations, with 1,952 records.
- August recorded the lowest number, with 681 records.
- Observation activity was highest during spring and declined during summer before gradually recovering toward the end of the year.
- April recorded approximately 2.9 times as many observations as August.

These differences may reflect a combination of seasonal bird activity, migration patterns, environmental conditions, and changes in observer participation.

### Bird Family Diversity

The warbler family (Parulidae) demonstrated the greatest recorded species richness, with 32 distinct species, followed by Anatidae with 27 and Scolopacidae with 23.

| Family | Common Family Name | Distinct Species |
|---|---|---:|
| Parulidae | New World Warblers | 32 |
| Anatidae | Ducks, Geese, and Swans | 27 |
| Scolopacidae | Sandpipers and Allies | 23 |

Family-level analysis provided an additional perspective on biodiversity by examining recorded species richness rather than total observation frequency.

### Geographic Distribution

Spatial visualizations revealed differences in observation distribution among selected species.

Great-tailed Grackle observations were concentrated in urban areas, while Green Heron observations showed concentrations near waterways.

The inclusion of species outside the highest-frequency rankings provided a broader geographic comparison and helped illustrate differences in recorded spatial distribution.

These patterns provide descriptive insights into recorded species distributions but should not be interpreted as definitive evidence of habitat preferences or population density.

## Limitations

- Citizen science observations are influenced by observer activity, accessibility, and reporting behavior.
- Observation counts do not necessarily represent individual bird counts or population abundance.
- Seasonal differences may reflect changes in reporting effort as well as ecological factors.
- Geographic concentrations should not be interpreted as definitive habitat preferences without further analysis.
- The eight-species spatial comparison represents a selected subset of the dataset and is not intended to represent all recorded species.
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

The use of frequency-based rankings and targeted spatial comparisons demonstrates how different analytical approaches can address complementary research questions within a single dataset.

The project also highlights the importance of interpreting citizen science data within the context of its limitations, particularly when distinguishing observation frequency from population abundance.

## Author

Douglas Gil-Enriquez

Data Analytics | GIS | Data Visualization
