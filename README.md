# GE Revenue Sensitivity & Macroeconomic Scenario Analysis

An FP&A-style financial analytics project designed to evaluate how macroeconomic conditions may influence General Electric (GE) revenue performance using SQL, Python, and Power BI.

---

## Dashboard Preview

![Dashboard Preview](screenshots/hero_dashboard.png)

## Skills Demonstrated

- SQL
- PostgreSQL
- Python
- pandas
- scikit-learn
- Power BI
- Financial Modeling
- Scenario Analysis
- FP&A Reporting
- Business Intelligence

## Business Problem

Large industrial companies such as General Electric are influenced by broader macroeconomic conditions, including industrial production trends and aviation demand.

Understanding how these external economic drivers affect revenue can help finance teams improve forecasting, scenario planning, and strategic decision-making.

This project explored the following business questions:

- Which macroeconomic variables appear most relevant to GE revenue performance?
- How sensitive is GE revenue to changing economic conditions?
- What potential revenue outcomes may occur under recessionary versus growth environments?

The goal was to create a simplified FP&A-style driver model capable of estimating directional revenue impact under different macroeconomic assumptions.
---

## Tools & Technologies

This project combined financial analysis, data engineering, statistical modeling, and business intelligence tools.

| Tool / Technology | Purpose |
|-------------------|---------|
| PostgreSQL | Data modeling, SQL joins, and data preparation |
| SQL | Cleaning, transforming, and joining financial + macroeconomic data |
| Python | Regression modeling and scenario simulation |
| pandas | Data manipulation and preprocessing |
| scikit-learn | Linear regression model development |
| Power BI | Executive dashboard and data visualization |
| yfinance | Collection of General Electric financial statement data |
| FRED Economic Data | Collection of macroeconomic indicators |

### Key Skills Demonstrated

- Financial analysis
- FP&A scenario planning
- Revenue forecasting
- SQL data modeling
- Data cleaning and transformation
- Regression analysis
- Executive dashboard design
- Business storytelling with data
---

## Data Sources

The project combined company financial statement data with macroeconomic indicators to build a simplified revenue driver model.

### Company Financial Data

General Electric financial statement data was collected using Python and the `yfinance` library.

Key financial metrics included:

- Revenue
- Income statement data
- Historical annual company performance

### Macroeconomic Data

Macroeconomic indicators were collected using Federal Reserve Economic Data (FRED).

The following variables were analyzed:

| Economic Indicator | Business Relevance |
|--------------------|-------------------|
| Industrial Production | Measures industrial economic activity and manufacturing demand |
| Air Traffic | Proxy for aerospace and aviation demand relevant to GE operations |
| GDP Growth | Broad measure of economic expansion |
| Interest Rates | Proxy for financing conditions and macroeconomic environment |

### Data Sources Used

- Yahoo Finance (`yfinance`)
- Federal Reserve Economic Data (FRED)
- General Electric historical financial reporting
---

## Project Workflow

The project followed a structured financial analytics workflow to simulate how macroeconomic conditions may influence General Electric revenue performance.

```text
Financial Statement Data
            +
Macroeconomic Data
            ↓
     PostgreSQL Data Model
            ↓
     SQL Cleaning & Joins
            ↓
   Python Regression Model
            ↓
   Scenario Simulation
            ↓
   Power BI Executive Dashboard
---

## SQL Data Modeling

Financial statement and macroeconomic datasets were imported into PostgreSQL and transformed into a modeling-ready dataset for analysis.

The objective was to create a unified driver model table that combined General Electric financial performance with macroeconomic indicators.

### SQL Workflow

The SQL process included:

- Importing financial statement data into PostgreSQL
- Importing macroeconomic datasets
- Cleaning and standardizing data types
- Handling missing values
- Joining datasets by fiscal year
- Creating a final modeling table for Python analysis

### Example SQL Join Logic

```sql
SELECT
    f.year,
    f.revenue,
    m.industrial_production,
    m.gdp_growth,
    m.interest_rate,
    m.air_traffic
FROM ge_income f
LEFT JOIN macro_data m
    ON f.year = m.year
ORDER BY f.year;
```

The final joined table (`ge_driver_model`) served as the primary dataset for regression modeling and scenario simulation.

### Key SQL Skills Demonstrated

- SQL joins
- Data cleaning and transformation
- Data modeling
- Table creation
- Financial data preparation
- Business-ready dataset design
---

## Python Regression & Scenario Modeling

A regression model was developed in Python to estimate how macroeconomic conditions may influence General Electric revenue performance.

The analysis focused on identifying relationships between external economic drivers and historical company revenue.

### Modeling Approach

A linear regression model was built using historical data to estimate directional revenue sensitivity.

Initial modeling included the following macroeconomic variables:

- Industrial Production
- GDP Growth
- Interest Rates
- Air Traffic

After testing the model, the final version was simplified to focus on the strongest and most economically relevant business drivers:

- Industrial Production
- Air Traffic

This adjustment improved interpretability and reduced model instability caused by limited historical observations.

### Why These Drivers?

| Variable | Business Rationale |
|----------|--------------------|
| Industrial Production | Proxy for industrial demand and manufacturing activity |
| Air Traffic | Proxy for aerospace demand relevant to GE operations |

### Scenario Modeling

The regression model was used to simulate potential revenue outcomes under different macroeconomic environments.

#### Baseline Scenario
Used the latest available macroeconomic conditions as the starting point for analysis.

#### Recession Scenario
Assumptions:

- Industrial Production: **-5%**
- Air Traffic: **-8%**

Purpose:

Simulate weaker industrial activity and reduced aviation demand.

#### Growth Scenario
Assumptions:

- Industrial Production: **+4%**
- Air Traffic: **+6%**

Purpose:

Simulate stronger macroeconomic and aviation demand conditions.

### Scenario Results

| Scenario | Estimated Revenue Impact |
|----------|--------------------------|
| Baseline | ~$41.2B |
| Recession | ~2% decline |
| Growth | ~3% increase |

### Key Python Skills Demonstrated

- Data cleaning with `pandas`
- Regression modeling with `scikit-learn`
- Scenario simulation
- Financial forecasting
- Data export for Power BI reporting

---

## Power BI Executive Dashboard

A Power BI dashboard was developed to communicate financial performance, macroeconomic conditions, and scenario forecasting in an executive-friendly format.

The dashboard was designed to replicate an FP&A-style reporting experience focused on answering four core business questions:

1. How has GE revenue changed over time?
2. Which macroeconomic drivers appear most relevant?
3. What may happen under recessionary conditions?
4. What revenue impact may occur under stronger economic growth?

### Dashboard Features

The dashboard includes:

- Historical revenue trend analysis
- Revenue scenario forecasting
- Macroeconomic KPI monitoring
- Revenue sensitivity visualization
- Executive summary insights

![Dashboard Screenshot](screenshots/dashboard.png)

### Dashboard Design Approach

The dashboard was intentionally designed with a clean executive layout emphasizing:

- Clear KPI visibility
- Minimal visual clutter
- Scenario storytelling
- CFO/FP&A-style reporting
---

## Key Findings

The analysis produced several business insights related to General Electric's revenue sensitivity to macroeconomic conditions.

### 1. GE Revenue Demonstrated Moderate Macroeconomic Sensitivity

The regression model suggested that General Electric revenue responds directionally to changes in broader economic conditions, particularly industrial activity and aviation demand.

Revenue appeared relatively resilient under modeled recession assumptions while still benefiting from stronger growth environments.

### 2. Industrial Production Appeared to Be a Meaningful Revenue Driver

Industrial production demonstrated a positive relationship with revenue performance, suggesting GE may benefit from stronger manufacturing and industrial economic activity.

This aligns with GE’s industrial operating exposure.

### 3. Aviation Demand Showed Business Relevance

Air traffic was included as a proxy for aerospace demand and appeared directionally relevant to revenue performance.

Given GE’s aviation business exposure, this relationship was economically intuitive.

### 4. Scenario Analysis Suggested Limited Downside and Moderate Upside

Modeled scenarios estimated:

| Scenario | Revenue Impact |
|----------|----------------|
| Recession | ~2% decline |
| Growth | ~3% increase |

The results suggest General Electric may experience moderate sensitivity to changing macroeconomic conditions rather than extreme volatility.

### 5. Model Simplification Improved Interpretability

Initial modeling using multiple macroeconomic variables produced unstable outputs due to limited historical observations.

The model was intentionally simplified to focus on:

- Industrial Production
- Air Traffic

This improved interpretability and created more economically realistic scenario outputs.
---

## Business Recommendations

Based on the modeled results, several practical FP&A considerations emerged.

### 1. Monitor Industrial Production as a Leading Indicator

Industrial production appeared directionally relevant to GE revenue performance.

Finance teams could monitor changes in industrial activity as an early signal for potential changes in revenue expectations and business demand.

### 2. Track Aviation Demand for Revenue Forecasting

Air traffic trends demonstrated business relevance given GE's aerospace exposure.

Monitoring aviation demand indicators may help improve forecasting assumptions for aviation-related revenue streams.

### 3. Incorporate Scenario Planning into Forecasting

The analysis highlighted the value of recession, baseline, and growth scenarios when evaluating future financial performance.

FP&A teams could use scenario planning to better understand:

- Revenue downside risk
- Growth opportunities
- Sensitivity to changing macroeconomic conditions

### 4. Expand the Model with Additional Data

Future forecasting accuracy may improve by incorporating:

- Quarterly financial data
- Longer historical periods
- Additional macroeconomic indicators
- Segment-level financial performance

This could enable more robust forecasting and deeper business insights.
---

## Project Files

The repository is organized to reflect a real-world analytics workflow.

```text
GE-Revenue-Sensitivity-Analysis/
│
├── data/
│   ├── ge_driver_model.csv
│   └── ge_scenario_results.csv
│
├── sql/
│   └── ge_sql_model.sql
│
├── python/
│   └── ge_financial_model.ipynb
│
├── dashboard/
│   └── ge_fp&a_dashboard.pbix
│
├── screenshots/
│   └── dashboard.png
│
└── README.md
```

### Repository Contents

| Folder | Description |
|---------|-------------|
| `/data` | Cleaned financial and macroeconomic datasets |
| `/sql` | SQL joins, transformations, and data preparation |
| `/python` | Regression modeling and scenario simulation |
| `/dashboard` | Power BI executive dashboard |
| `/screenshots` | Dashboard and supporting visuals |
| `README.md` | Project documentation |

---

## Future Improvements

Future versions of this project could include additional modeling sophistication and broader financial analysis.

Potential enhancements include:

### Data Improvements

- Incorporating quarterly financial statement data
- Expanding historical observations
- Adding segment-level GE financial data
- Including additional macroeconomic indicators

### Modeling Improvements

- Testing alternative forecasting models
- Building sensitivity analysis across multiple variables
- Creating rolling forecast assumptions
- Adding automated data refresh pipelines

### Dashboard Improvements

- Interactive scenario selection
- Dynamic forecasting assumptions
- Segment-level performance views
- Executive benchmarking visuals

---

## Conclusion

This project demonstrates an end-to-end financial analytics workflow combining SQL, Python, and Power BI to evaluate General Electric revenue sensitivity to macroeconomic conditions.

The analysis incorporated financial statement data, macroeconomic indicators, regression modeling, scenario planning, and executive reporting to simulate how changing economic environments may influence revenue performance.

The project reflects practical skills relevant to Financial Planning & Analysis (FP&A), financial analytics, business intelligence, and finance systems roles.