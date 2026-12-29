# Movie Data Analysis (SQL and Python)

What do budgets, genres and ratings show about movie performance? I explored the TMDB movie metadata in SQLite, then built a simple model of profitability.

## Data
- Source: [TMDB Movie Metadata, Kaggle](https://www.kaggle.com/datasets/tmdb/tmdb-movie-metadata), 4,803 movies
- Cleaning: removed a header row that was imported as data
- Budget analysis uses the 3,229 movies with non-zero budget and revenue
- "Profitable" here means revenue greater than budget. It ignores marketing and distribution costs.

## Findings

### Highest-grossing movies
Avatar ($2.79B), Titanic ($1.85B) and The Avengers ($1.52B).

### Budget and revenue
| Budget | Movies | Average revenue | Revenue above budget |
|---|---|---|---|
| Under $10M | 732 | $28M | 76% |
| $10M to under $50M | 1,541 | $77M | 72% |
| $50M to under $100M | 638 | $169M | 75% |
| $100M and over | 318 | $454M | 91% |

Bigger budgets go with higher average revenue. The $100M+ group was also the most likely to earn back its budget.

### Ratings by genre
Eight genres compared, excluding zero ratings. A movie can count in more than one genre.

| Genre | Average rating | Movies |
|---|---|---|
| Drama | 6.39 | 2,297 |
| Animation | 6.34 | 234 |
| Documentary | 6.24 | 110 |
| Romance | 6.21 | 894 |
| Thriller | 6.01 | 1,274 |
| Action | 5.99 | 1,154 |
| Comedy | 5.95 | 1,722 |
| Horror | 5.63 | 519 |

### Hidden gems
Rated 7.5 or higher, at least 50 votes, revenue under $1M: Seven Samurai (8.2), Metropolis (8.0), The Last Waltz (7.9), Akira (7.8) and Children of Heaven (7.8). Recorded revenue for some older or international films looks incomplete.

### Releases
2009 had the most releases in this dataset (247).

## Profitability model
80/20 stratified split on the 3,229 movies.

| Model | Accuracy | Precision | Recall | F1 |
|---|---|---|---|---|
| Always predict "profitable" | 75.5% | | | |
| Logistic Regression | 79.3% | 83.3% | 90.8% | 86.9% |
| Random Forest | 81.0% | 84.8% | 91.2% | 87.9% |

Vote count and popularity were the most important features in the Random Forest.

**Limitation:** vote count, popularity and rating are only known after release, so this model cannot forecast a new movie's success. A next step is to retrain using only information available before release.

## Files
- `queries.sql`: SQL analysis
- `ml_model.py`: profitability model
- `movies.csv`: dataset

## Run it
Import `movies.csv` into DB Browser for SQLite as a table named `movies` (first row as column names), then run `queries.sql`. For the model:

    pip install pandas scikit-learn
    python ml_model.py
