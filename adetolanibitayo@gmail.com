#Adetolani Ige (adetolanibitayo@gmail.com)

Key Findings
1. *Demographic Vulnerability Dominates:* Exploratory Data Analysis and correlation testing revealed that 
*age—specifically infants and young children (is_infant)—is the strongest predictor of climate-sensitive mortality*
in this dataset.


2. *Non-Linear Weather Interactions:* Individual daily temperatures (max_temperature, avg_temperature) showed minimal
linear correlation on their own, confirming that climate-related mortality is driven by *combined seasonal, rainfall,
and demographic factors* rather than single-day heat spikes alone.


3. *Model Selection & Preprocessing Impact:* Standardizing features (StandardScaler) enabled *Support Vector Machine
(73.81% Accuracy, 80.38% F1-Score)* and *Logistic Regression (73.65%)* to outperform unscaled tree models (Decision Tree: 70.79%,
Random Forest: 73.33%).


Actionable Recommendations for Public Health

* *Prioritize Pediatric & Maternal Outreach:* Health authorities should focus preventative surveillance, vaccination, 
and hydration/sanitation campaigns on infants and children under five during high-risk rainfall and seasonal transitions.
* *Multi-Factor Early Warning Alerts:* Instead of triggering alerts based solely on maximum temperature, 
regional health systems should combine seasonal calendars (death_month), precipitation trends, and demographic vulnerability 
maps (zone) to deploy medical supplies proactively.
