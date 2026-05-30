<div align="center">

# 📱 Mobile Price Predictor

### *Estimate smartphone prices in INR using machine learning.*

A **Linear Regression** pipeline with **OneHot encoding** and **StandardScaler**, served through a clean **Flask** web app with live price predictions.

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white" />
  <img src="https://img.shields.io/badge/Flask-3.0-000000?style=for-the-badge&logo=flask&logoColor=white" />
  <img src="https://img.shields.io/badge/scikit--learn-F7931E?style=for-the-badge&logo=scikit-learn&logoColor=white" />
  <img src="https://img.shields.io/badge/Pandas-Data-150458?style=for-the-badge&logo=pandas&logoColor=white" />
  <img src="https://img.shields.io/badge/R%C2%B2~0.82-22c55e?style=for-the-badge" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" />
</p>

<p align="center">
  <a href="#-features">Features</a> ·
  <a href="#-how-it-works">How It Works</a> ·
  <a href="#-quick-start">Quick Start</a> ·
  <a href="#-project-structure">Structure</a>
</p>

</div>

---

## ✨ Features

- 📊 **End-to-end ML pipeline** — Data cleaning, feature engineering, training, and model export in one notebook.
- 🎯 **82% R² accuracy** — Strong performance on held-out test data.
- 🌐 **Flask web app** — Fill in specs, click predict, get instant INR price estimate.
- 📋 **Dynamic dropdowns** — Company, model, and processor options loaded from real dataset (19 brands, 900+ models).
- 🎨 **Modern dark UI** — Clean, responsive form with styled results.

---

## 🧠 How It Works

```mermaid
flowchart LR
    A[mobile.csv] --> B[Clean & rename columns]
    B --> C[Feature selection]
    C --> D[OneHotEncoder + StandardScaler]
    D --> E[Linear Regression]
    E --> F[mobile_price.pkl]
    F --> G[Flask /predict API]
    G --> H[Price in INR]
```

| Stage | Technique |
|-------|-----------|
| **Features** | Company, Model, RAM, Cameras, Processor, Battery, Screen Size |
| **Preprocessing** | `ColumnTransformer` with OneHotEncoder + StandardScaler |
| **Model** | `LinearRegression` in sklearn `Pipeline` |
| **Metric** | R² ≈ **0.82** on test set |
| **Serving** | Flask POST `/predict` → JSON `{ "price": 85409.46 }` |

---

## 📂 Project Structure

```
mobile-price-predictor/
├── 📓 mobile_price_prediction.ipynb   ← ML pipeline (train & export model)
├── 🐍 main.py                           ← Flask server (port 5001)
├── 📦 mobile_price.pkl                  ← Trained pipeline
├── 📄 cleaned_csv.csv                   ← Processed dataset
├── 📄 mobile.csv                        ← Raw dataset
├── 📁 templates/index.html              ← Web UI
├── 📁 static/css/style.css              ← Styling
├── 📋 requirements.txt
├── 📜 LICENSE
└── 📖 README.md
```

---

## 🚀 Quick Start

### 1️⃣ Clone

```bash
git clone https://github.com/CHIRAGKUMAR1718/mobile-price-predictor.git
cd mobile-price-predictor
```

### 2️⃣ Install dependencies

```bash
pip install -r requirements.txt
```

### 3️⃣ Run the app

```bash
python main.py
```

Open 👉 **http://127.0.0.1:5001**

> Uses port **5001** so it won't conflict with other Flask apps on 5000.

### 4️⃣ (Optional) Retrain the model

```bash
jupyter notebook mobile_price_prediction.ipynb
```

Run all cells to regenerate `mobile_price.pkl` and `cleaned_csv.csv`.

---

## 🎯 Example

**Input:** Apple · iPhone 16 128GB · 6 GB RAM · 12 MP front · 48 MP back · A17 Bionic · 3600 mAh · 6.0"

**Output:** ~₹85,409 (actual list price in dataset: ₹79,999)

---

## 🛠️ Tech Stack

| Layer | Tools |
|-------|-------|
| ML | scikit-learn, pandas, numpy |
| Backend | Flask, pickle |
| Frontend | HTML, CSS, vanilla JavaScript |
| Data | 930 smartphones, India launch prices |

---

## 🤝 Contributing

Fork → branch → commit → pull request. Stars are welcome!

---

## 📜 License

MIT — see [`LICENSE`](LICENSE).

---

## 🙋‍♂️ Author

<div align="center">

**Chirag Kumar**

<p>
  <a href="https://github.com/CHIRAGKUMAR1718"><img src="https://img.shields.io/badge/GitHub-CHIRAGKUMAR1718-181717?style=for-the-badge&logo=github" /></a>
</p>

⭐ If this helped you, drop a star!

</div>
