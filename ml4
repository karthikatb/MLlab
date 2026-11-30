
# 1. Import required libraries

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

from sklearn.datasets import fetch_20newsgroups
from sklearn.model_selection import train_test_split

from sklearn.feature_extraction.text import CountVectorizer

from sklearn.naive_bayes import MultinomialNB, BernoulliNB

from sklearn.metrics import (
    accuracy_score,
    precision_score,
    recall_score,
    f1_score
)


# 2. Load the complete dataset

data = fetch_20newsgroups(
    subset="all",
    remove=("headers", "footers", "quotes")
)


# 3. Separate input and output

X = data.data
y = data.target

print("Total documents:", len(X))
print("Total classes:", len(data.target_names))


# 4. Split the dataset into training and testing data

X_train_text, X_test_text, y_train, y_test = train_test_split(
    X,
    y,
    test_size=0.2,
    random_state=42,
    stratify=y
)

print("\nTraining documents:", len(X_train_text))
print("Testing documents:", len(X_test_text))


# 5. Convert text into numerical features
# For Multinomial Naive Bayes

vectorizer = CountVectorizer(
    stop_words="english",
    min_df=2
)

X_train = vectorizer.fit_transform(X_train_text)

X_test = vectorizer.transform(X_test_text)


# 6. Train Multinomial Naive Bayes model

mnb = MultinomialNB()

mnb.fit(X_train, y_train)

y_pred_mnb = mnb.predict(X_test)


# 7. Convert text into binary features
# For Bernoulli Naive Bayes

binary_vectorizer = CountVectorizer(
    stop_words="english",
    min_df=2,
    binary=True
)

X_train_binary = binary_vectorizer.fit_transform(
    X_train_text
)

X_test_binary = binary_vectorizer.transform(
    X_test_text
)


# 8. Train Bernoulli Naive Bayes model

bnb = BernoulliNB()

bnb.fit(X_train_binary, y_train)

y_pred_bnb = bnb.predict(X_test_binary)


# 9. Calculate evaluation metrics

results = pd.DataFrame({

    "Model": [
        "Multinomial NB",
        "Bernoulli NB"
    ],

    "Accuracy": [
        accuracy_score(y_test, y_pred_mnb),
        accuracy_score(y_test, y_pred_bnb)
    ],

    "Precision": [
        precision_score(
            y_test, y_pred_mnb,
            average="macro",
            zero_division=0
        ),
        precision_score(
            y_test, y_pred_bnb,
            average="macro",
            zero_division=0
        )
    ],

    "Recall": [
        recall_score(
            y_test, y_pred_mnb,
            average="macro",
            zero_division=0
        ),
        recall_score(
            y_test, y_pred_bnb,
            average="macro",
            zero_division=0
        )
    ],

    "F1-Score": [
        f1_score(
            y_test, y_pred_mnb,
            average="macro",
            zero_division=0
        ),
        f1_score(
            y_test, y_pred_bnb,
            average="macro",
            zero_division=0
        )
    ]
})


# 10. Display the results

print("\nModel Performance Comparison:\n")

print(results)


# 11. Plot comparison graph

ax = results.set_index("Model").plot(
    kind="bar",
    figsize=(10, 6)
)

plt.title("Multinomial NB vs Bernoulli NB")

plt.xlabel("Models")

plt.ylabel("Performance Score")

plt.ylim(0, 1.02)

plt.xticks(rotation=0)

plt.legend(title="Metrics")

plt.grid(axis="y", alpha=0.3)

for container in ax.containers:
    ax.bar_label(container, fmt="%.3f", padding=2)

plt.tight_layout()

plt.show()
