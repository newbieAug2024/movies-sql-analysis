# 🎬 Movies Data Analysis — SQL Portfolio Project

A data analysis project exploring **4,800+ movies** from the TMDB dataset using SQL.  
This was my first end-to-end data analytics project, where I cleaned real-world data and uncovered insights about movie genres, budgets, ratings, and box office performance.

---

## 📁 Dataset
- **Source:** [TMDB Movie Metadata — Kaggle](https://www.kaggle.com/datasets/tmdb/tmdb-movie-metadata)
- **Size:** 4,802 movies
- **Key columns:** title, genres, budget, revenue, vote_average, release_date, runtime

---

## 🛠️ Tools Used
- **SQL (SQLite)** — data cleaning & analysis
- **DB Browser for SQLite** — query execution & database management
- **Python (pandas, scikit-learn)** — profitability classification model

---

## 🔍 Questions Explored

### 1. 🏆 What are the top 10 highest-grossing movies?
Avatar leads with $2.78 billion in revenue, followed by Titanic ($1.84B) and The Avengers ($1.51B).  
Blockbuster franchises dominate the top 10, with no independent films in sight.

### 2. ⭐ Which genres have the highest average audience ratings?
| Genre | Avg Rating | Total Movies |
|---|---|---|
| Documentary | 6.66 | 103 |
| Drama | 6.45 | 2,275 |
| Animation | 6.34 | 234 |
| Romance | 6.23 | 891 |
| Horror | 5.69 | 513 |

Despite having the fewest movies, Documentaries consistently outperform all other genres in ratings, while Horror receives the harshest audience criticism.

### 3. 💎 Hidden Gems — High Ratings, Low Revenue
Movies with a rating ≥ 7.5 but revenue under $1 million:
| Title | Rating | Revenue |
|---|---|---|
| Dancer, Texas Pop. 81 | 10.0 | $565,592 |
| Seven Samurai | 8.2 | $271,841 |
| Akira | 7.8 | $553,171 |
| Children of Heaven | 7.8 | $900,000 |

Foreign films and indie productions dominate this list — critically loved but commercially invisible.

### 4. 📅 Which year had the most movie releases?
**2009** saw the highest number of releases with **247 movies** — the same year Avatar became the highest-grossing film of all time.

### 5. 💰 Do bigger budgets mean more revenue?
| Budget Category | Total Movies | Avg Revenue |
|---|---|---|
| Blockbuster (>$100M) | 2,497 | $148,472,209 |
| High ($50M–$100M) | 301 | $38,292,664 |
| Medium ($10M–$50M) | 317 | $23,329,682 |
| Low (<$10M) | 114 | $16,112,297 |

In Hollywood, it's go big or go home. Blockbuster films dominate revenue, but mid-budget films ($10M–$100M) are the riskiest investment — spending heavily while earning relatively little in return.

---

## 💡 Key Insights
1. **Avatar, Titanic, and The Avengers** are the undisputed box office champions
2. **Documentaries** are the most critically appreciated genre despite low volume
3. **Hidden gems exist** — foreign and indie films punch far above their weight in ratings
4. **2009** was Hollywood's busiest and most successful year in this dataset
5. **Only blockbuster budgets** reliably generate strong returns; mid-budget films are a gamble

---

## 🤖 Bonus: Profitability Prediction Model

Extended this project beyond SQL analysis into a simple classification model: **predicting whether a movie was profitable (revenue > budget) using pre-release metadata.**

### Approach
- Filtered to 3,229 movies with valid, non-zero budget and revenue
- Features used: budget, popularity, runtime, vote average, vote count, genre count, release year
- 80/20 train/test split (stratified to preserve class balance)
- Compared Logistic Regression and Random Forest classifiers against a naive majority-class baseline

### Results
| Model | Accuracy | Precision | Recall | F1 |
|---|---|---|---|---|
| Naive baseline (always "profitable") | 75.5% | — | — | — |
| Logistic Regression | 79.3% | 83.3% | 90.8% | 86.9% |
| **Random Forest** | **81.0%** | **84.8%** | **91.2%** | **87.9%** |

### Key finding
`vote_count` and `popularity` were the strongest predictors of profitability — stronger than `budget` itself — suggesting audience engagement signals matter more than production spend when predicting commercial success.

**Script:** `ml_model.py`

---

## 📂 Project Structure
```
movies-sql-analysis/
│
├── README.md          # Project overview and findings (this file)
├── queries.sql        # All SQL queries used in the analysis
├── ml_model.py         # Classification model predicting movie profitability
└── movies.csv         # Raw dataset (from Kaggle)
```

---

## 🌱 What I Learned
- Importing and cleaning real-world messy data (JSON stored as text, header rows as data)
- Using `GROUP BY`, `ORDER BY`, `CAST`, `CASE WHEN`, `UNION ALL`, and `LIKE`
- Extracting years from dates using `strftime()`
- Thinking analytically — not just writing queries, but interpreting what results mean
- Debugging errors and finding workarounds (a core real-world analyst skill!)

---

## 🚀 Future Improvements
- Analyze which directors have the highest average ratings
- Look at how ratings have changed over decades
- Build visualizations using Python (Matplotlib or Seaborn)

---

*This is my first SQL data analytics project. Feedback welcome!*
