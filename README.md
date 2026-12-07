# -climate-sensitivity-prediction
Machine learning model predicting climate-sensitive mortality cases using weather and demographic features.
## Business Problem
Extreme weather conditions and seasonal climate shifts pose severe risks to public health. This project builds supervised machine learning models to predict whether recorded mortality cases are climate-sensitive (1) or non-climate-sensitive (0) using demographic, spatial, and daily weather indicators, helping health authorities prioritize early warnings and medical resources for vulnerable populations.
## Dataset Overview
* Training Set:* 3,146 records with 13 original features (demographic, location, and daily weather variables) plus the binary target (is_climate_sensitive).
* Test Set:* 1,030 records evaluated for final climate-sensitivity predictions.
  ## Key EDA Findings
* Class Distribution:* The target exhibits a *~65% vs. 35% class balance* (~2,050 climate-sensitive cases vs. ~1,100 non-climate-sensitive cases).
* Demographic Vulnerability:* *Infants and young children* account for the vast majority of climate-sensitive cases (median age near 0–1 years; 75% aged 16 or younger), whereas single-day peak temperatures alone show nearly identical medians (~26°C) across both classes—confirming that non-linear weather interactions drive risk.
 ## Model Comparison Results
After data cleaning, feature engineering (temp_range, heat_spike, is_elderly, is_infant, is_rainy, and seasonal date features), StandardScaler preprocessing, and 5-fold GridSearchCV tuning, four classification models were compared on the validation set:

| Model | Validation Accuracy | F1-Score |
| :--- | :---: | :---: |
| *Decision Tree* | 70.79% | 77.82% |
| *Random Forest (Tuned)* | 73.33% | 80.09% |
| *Logistic Regression* | 73.65% | 80.19% |
| *Support Vector Machine (Tuned SVM - Winner)* | *73.81%* | *80.38%* |
