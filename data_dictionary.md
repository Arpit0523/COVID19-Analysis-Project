# Data Sources Documentation

## Primary Dataset

### Our World in Data (OWID) COVID-19 Dataset
- **URL:** https://github.com/owid/covid-19-data
- **File:** owid-covid-data.csv
- **License:** Creative Commons BY
- **Update Frequency:** Daily
- **Coverage:** 200+ countries, Jan 2020 - Present
- **Size:** ~100,000 rows, 60+ columns

**Key Fields:**
| Column | Description | Data Type |
|--------|-------------|-----------|
| date | Date of observation | DATE |
| location | Country/region name | VARCHAR |
| total_cases | Cumulative confirmed cases | INT |
| new_cases | New confirmed cases | INT |
| total_deaths | Cumulative deaths | INT |
| people_vaccinated | People with at least one dose | INT |

## Secondary Datasets

[Add Johns Hopkins and other sources]

## Data Quality Notes
- Vaccination data starts from December 2020
- Some countries report weekly instead of daily
- Negative values indicate data corrections