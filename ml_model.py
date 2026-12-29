"""
Movie Profitability Prediction
--------------------------------
Predicts whether a movie was profitable (revenue > budget) using
movie metadata. Note: popularity, vote_count and vote_average are only
known after release, so this model cannot forecast a new movie's success.

Dataset: TMDB 5000 Movies (movies.csv, same dataset as the SQL analysis
in this repo)
"""
import pandas as pd
import json
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import accuracy_score, precision_score, recall_score, f1_score, confusion_matrix

# --- Load & clean ---
df = pd.read_csv('movies.csv')
df = df[(df['budget'] > 0) & (df['revenue'] > 0)].copy()  # drop unreported budget/revenue
df['profitable'] = (df['revenue'] > df['budget']).astype(int)
df['release_year'] = pd.to_datetime(df['release_date'], errors='coerce').dt.year

def count_genres(g):
    try:
        return len(json.loads(g.replace("'", '"')))
    except Exception:
        return 0
df['genre_count'] = df['genres'].apply(count_genres)

features = ['budget', 'popularity', 'runtime', 'vote_average', 'vote_count', 'genre_count', 'release_year']
X, y = df[features], df['profitable']

# --- Train/test split (stratified to preserve class balance) ---
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42, stratify=y
)

# --- Logistic Regression (scaled) ---
scaler = StandardScaler()
X_train_scaled = scaler.fit_transform(X_train)
X_test_scaled = scaler.transform(X_test)
log_reg = LogisticRegression(random_state=42, max_iter=1000)
log_reg.fit(X_train_scaled, y_train)
pred_lr = log_reg.predict(X_test_scaled)

# --- Random Forest ---
rf = RandomForestClassifier(n_estimators=200, max_depth=6, random_state=42)
rf.fit(X_train, y_train)
pred_rf = rf.predict(X_test)

def report(name, y_true, y_pred):
    print(f"\n=== {name} ===")
    print(f"Accuracy:  {accuracy_score(y_true, y_pred):.3f}")
    print(f"Precision: {precision_score(y_true, y_pred):.3f}")
    print(f"Recall:    {recall_score(y_true, y_pred):.3f}")
    print(f"F1 Score:  {f1_score(y_true, y_pred):.3f}")
    print("Confusion Matrix:\n", confusion_matrix(y_true, y_pred))

baseline_acc = max(y_test.mean(), 1 - y_test.mean())
print(f"Naive baseline accuracy (majority class): {baseline_acc:.3f}")
report("Logistic Regression", y_test, pred_lr)
report("Random Forest", y_test, pred_rf)

print("\n=== Feature importance (Random Forest) ===")
print(pd.Series(rf.feature_importances_, index=features).sort_values(ascending=False))
