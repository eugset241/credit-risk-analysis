# Methodology

## Objective
Build an educational binary classification workflow for historical credit-risk data. The target is `credit_risk`, with `0` representing an unfavorable historical outcome and `1` a favorable historical outcome.

## Workflow
1. Load and validate the source data; rename fields using the supplied codebook.
2. Perform exploratory and statistical analysis.
3. Split the data using stratification: 60% training, 20% validation, and 20% final test (random state 123).
4. Fit preprocessing inside scikit-learn pipelines. Numeric features are standardized; categorical features are one-hot encoded.
5. Compare Logistic Regression and Random Forest using stratified five-fold cross-validation on the development data.
6. Select thresholds on development data to balance precision and recall for class 0, using class-0 F1 as the primary selection metric.
7. Refit the selected pipelines on the full development set and evaluate once on the untouched final test set.
8. Explore model coefficients and validation-set permutation importance.

## Final test results recorded in the supplied project
| Model | Threshold | Accuracy | Precision (class 0) | Recall (class 0) | F1 (class 0) |
|---|---:|---:|---:|---:|---:|
| Logistic Regression | 0.65 | 0.7700 | 0.5921 | 0.7500 | 0.6618 |
| Random Forest | 0.70 | 0.7100 | 0.5111 | 0.7667 | 0.6133 |

Logistic Regression was retained as the preferred model because it achieved the highest class-0 F1 score (0.6618), offering a better balance between precision and recall for the unfavorable credit-risk class. The confusion matrix for Logistic Regression was `[[45, 15], [31, 109]]` (rows: actual classes 0 and 1; columns: predicted classes 0 and 1). The cleaned pipeline also records the Random Forest test result at threshold 0.70: accuracy 0.71, class-0 precision 0.5111, recall 0.7667, and F1 0.6133.

## Limitations
- The dataset is historical and contains 1,000 observations; results may not generalize to present-day applicants or other lending populations.
- Integer-coded categorical variables require interpretation through the supplied codebook.
- Statistical tests identify associations, not causal effects.
- Threshold selection across a finite grid can overfit the development sample; cross-validation results are model-selection evidence, not an unbiased final estimate.
- Permutation importance can be unstable and can be affected by correlated predictors. The validation-based interpretation is exploratory.
- This is an educational portfolio project, not a production credit-decision system. Real-world use would require further validation, calibration, fairness analysis, governance, and regulatory review.


## Reproducibility note

During cleanup, the original notebook's Random Forest final-test metrics did not reproduce when the pipeline was rebuilt and executed end to end. The earlier notebook also contained a manually assembled comparison table. The cleaned notebook therefore recalculates all metrics directly from predictions and records the result produced by the cleaned pipeline. Use the dependency versions listed in `requirements.txt` when reproducing the current report. Do not mix the earlier exploratory Random Forest figures with the cleaned run.
