Naive baseline accuracy (majority class): 0.755

=== Logistic Regression ===
Accuracy:  0.793
Precision: 0.833
Recall:    0.908
F1 Score:  0.869
Confusion Matrix:
 [[ 69  89]
 [ 45 443]]

=== Random Forest ===
Accuracy:  0.810
Precision: 0.848
Recall:    0.912
F1 Score:  0.879
Confusion Matrix:
 [[ 78  80]
 [ 43 445]]

=== Feature importance (Random Forest) ===
vote_count      0.378554
popularity      0.267694
budget          0.112848
release_year    0.093344
vote_average    0.079170
runtime         0.049041
genre_count     0.019348
dtype: float64
