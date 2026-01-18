-- =============================================
-- COVID-19 Data Analysis Project
-- Database Creation and Schema Definition
-- =============================================

-- Step 1: Create Database
DROP DATABASE IF EXISTS covid19_analysis;
CREATE DATABASE covid19_analysis;
USE covid19_analysis;

-- =============================================
-- Table 1: Countries (Dimension Table)
-- Stores static country information
-- =============================================
CREATE TABLE countries (
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(100) NOT NULL UNIQUE,
    iso_code VARCHAR(10),
    continent VARCHAR(50),
    population BIGINT,
    population_density DECIMAL(10,2),
    median_age DECIMAL(5,2),
    aged_65_older DECIMAL(5,2),
    aged_70_older DECIMAL(5,2),
    gdp_per_capita DECIMAL(10,2),
    cardiovasc_death_rate DECIMAL(10,2),
    diabetes_prevalence DECIMAL(5,2),
    life_expectancy DECIMAL(5,2),
    human_development_index DECIMAL(5,3),
    INDEX idx_country_name (country_name),
    INDEX idx_continent (continent)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- Table 2: Daily Cases (Fact Table)
-- Stores daily COVID-19 case and death statistics
-- =============================================
CREATE TABLE daily_cases (
    case_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    country_id INT NOT NULL,
    date DATE NOT NULL,
    new_cases INT DEFAULT 0,
    total_cases BIGINT DEFAULT 0,
    new_deaths INT DEFAULT 0,
    total_deaths BIGINT DEFAULT 0,
    new_cases_per_million DECIMAL(10,2),
    total_cases_per_million DECIMAL(10,2),
    new_deaths_per_million DECIMAL(10,2),
    total_deaths_per_million DECIMAL(10,2),
    reproduction_rate DECIMAL(5,2),
    FOREIGN KEY (country_id) REFERENCES countries(country_id) ON DELETE CASCADE,
    UNIQUE KEY unique_country_date (country_id, date),
    INDEX idx_date (date),
    INDEX idx_country_date (country_id, date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- Table 3: Vaccinations (Fact Table)
-- Stores vaccination progress data
-- =============================================
CREATE TABLE vaccinations (
    vax_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    country_id INT NOT NULL,
    date DATE NOT NULL,
    total_vaccinations BIGINT,
    people_vaccinated BIGINT,
    people_fully_vaccinated BIGINT,
    total_boosters BIGINT,
    new_vaccinations INT,
    new_vaccinations_smoothed INT,
    total_vaccinations_per_hundred DECIMAL(10,2),
    people_vaccinated_per_hundred DECIMAL(10,2),
    people_fully_vaccinated_per_hundred DECIMAL(10,2),
    total_boosters_per_hundred DECIMAL(10,2),
    FOREIGN KEY (country_id) REFERENCES countries(country_id) ON DELETE CASCADE,
    UNIQUE KEY unique_country_date_vax (country_id, date),
    INDEX idx_date_vax (date),
    INDEX idx_country_date_vax (country_id, date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- Table 4: Testing (Fact Table)
-- Stores COVID-19 testing statistics
-- =============================================
CREATE TABLE testing (
    test_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    country_id INT NOT NULL,
    date DATE NOT NULL,
    total_tests BIGINT,
    new_tests INT,
    new_tests_smoothed INT,
    total_tests_per_thousand DECIMAL(10,2),
    new_tests_per_thousand DECIMAL(10,2),
    new_tests_smoothed_per_thousand DECIMAL(10,2),
    positive_rate DECIMAL(5,4),
    tests_per_case DECIMAL(10,2),
    tests_units VARCHAR(50),
    FOREIGN KEY (country_id) REFERENCES countries(country_id) ON DELETE CASCADE,
    UNIQUE KEY unique_country_date_test (country_id, date),
    INDEX idx_date_test (date),
    INDEX idx_country_date_test (country_id, date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- Table 5: Hospitalizations (Fact Table)
-- Stores hospital and ICU admission data
-- =============================================
CREATE TABLE hospitalizations (
    hosp_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    country_id INT NOT NULL,
    date DATE NOT NULL,
    icu_patients INT,
    hosp_patients INT,
    weekly_icu_admissions INT,
    weekly_hosp_admissions INT,
    icu_patients_per_million DECIMAL(10,2),
    hosp_patients_per_million DECIMAL(10,2),
    weekly_icu_admissions_per_million DECIMAL(10,2),
    weekly_hosp_admissions_per_million DECIMAL(10,2),
    FOREIGN KEY (country_id) REFERENCES countries(country_id) ON DELETE CASCADE,
    UNIQUE KEY unique_country_date_hosp (country_id, date),
    INDEX idx_date_hosp (date),
    INDEX idx_country_date_hosp (country_id, date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- Verify Tables Created
-- =============================================
SHOW TABLES;

-- View table structures
DESCRIBE countries;
DESCRIBE daily_cases;
DESCRIBE vaccinations;
DESCRIBE testing;
DESCRIBE hospitalizations;