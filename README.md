<div align="center">

<img src="title.svg" alt="E-commerce Pricing Analytics: Are Amazon.in Discounts Real?" width="100%">

<br>



![MySQL](https://img.shields.io/badge/MySQL-171717?style=for-the-badge&logo=mysql&logoColor=FFF21A)
![Python](https://img.shields.io/badge/Python-171717?style=for-the-badge&logo=python&logoColor=FFF21A)
![Pandas](https://img.shields.io/badge/Pandas-171717?style=for-the-badge&logo=pandas&logoColor=A66BFF)
![Excel](https://img.shields.io/badge/Excel-171717?style=for-the-badge&logo=microsoftexcel&logoColor=A66BFF)
![Generative AI](https://img.shields.io/badge/Gen%20AI-171717?style=for-the-badge&logo=googlegemini&logoColor=A66BFF)
![Streamlit](https://img.shields.io/badge/Streamlit-171717?style=for-the-badge&logo=streamlit&logoColor=A66BFF)
<br>


[**View Dashboard**](price_history_analysis.xlsx) &nbsp;&nbsp; | [**Python Notebook**](fake_discount_analysis.ipynb) &nbsp;&nbsp; |  [**SQL Queries**](Analysis_queries.sql)

</div>

---

## 😉 VIEW THE WORK
  
![Dashboard](Pricing_dashboard.png)

</div>

---

## 🤔The Question 

Online stores show big "% OFF" tags. Those tags are calculated against the **MRP**, which does not always reflect what the product has actually been selling for.

This project asks a simple question:

> **If a product shows a 40% discount, is the price really 40% lower than usual?**

To answer it, every product is compared against its own **90-day average price**.

---

## 💕Key Findings 

<div align="left">
  
 ### Statistical Tests (Hypothesis Testing)


| Test | Method | Finding | p-value |
|---|---|---|---|
| Advertised vs real discount | Wilcoxon signed-rank | 38.0% vs 0.9% | < 0.001 |
| Fashion vs other categories | Mann-Whitney U | 8.4% vs -2.3% real discount | 0.004 |
| Misleading share above 50% | Binomial test | 27 of 32 (84%) | < 0.001 |

> Group comparisons on 33 hand-selected products, not a randomized A/B experiment. 

| Products analysed | Avg. advertised discount | Avg. real discount | Inflation gap | Not reflected in price trend |
|:---:|:---:|:---:|:---:|:---:|
| **33** | **38.0%** | **0.9%** | **37.1 pts** | **27 of 33 (82%)** |

</div>

- The average advertised discount was **38.0%**, but measured against the 90-day average price the real discount was only **0.9%**.
- **27 of 33 products (82%)** showed a discount that was not reflected in their price history.
- **18 products** were priced *above* their own 90-day average on the day of the snapshot.
- **Fashion** had the widest gap between advertised and real discount (**50.7 pts**), followed by Home Appliances (34.9 pts) and Electronics (27.7 pts).

### 🤖By Category

| Category | Products | Advertised | Real | Gap (pts) |
|---|:---:|:---:|:---:|:---:|
| Electronics | 12 | 25.9% | -1.8% | 27.7 |
| Home Appliances | 11 | 32.0% | -2.9% | 34.9 |
| Fashion | 10 | 59.2% | 8.4% | 50.7 |

### 💪Verdict Split

| Verdict | Products | Share |
|---|:---:|:---:|
| Misleading | 27 | 81.8% |
| Partly genuine | 3 | 9.1% |
| Genuine | 2 | 6.1% |
| No discount | 1 | 3.0% |

---

## 🙂‍↔️ Method

**Advertised discount** = (MRP − current price) / MRP

**Real discount** = (90-day average price − current price) / 90-day average price

**Inflation gap** = advertised discount − real discount

| Verdict | Rule |
|---|---|
| Genuine | Real discount is at least 50% of the advertised discount |
| Partly genuine | Real discount is at least 20% of the advertised discount |
| Misleading | Real discount is below 20% of the advertised discount |
| No discount | Current price is not below MRP |

> The 50% and 20% thresholds are assumptions made for this project and can be changed.

---

## 🤖 Workflow

```
Amazon.in + Keepa  →  Excel (data entry)  →  MySQL  →  SQL analysis
                                                    ↘
                                     Python (Pandas, NumPy, Matplotlib)
                                                    ↘
                              CSV export  →  Excel (Power Query)  →  Dashboard
AI Assistant:
Question (English) → Gemini API → SQL query → MySQL → Streamlit result
```

| Stage | What was done |
|---|---|
| **1. Data collection** | Collected MRP and current price from Amazon.in product pages, and 90-day average, lowest and highest price from Keepa, for 33 products across 3 categories (04-Dec-2026). |
| **2. Data quality** | Checked missing values and duplicate IDs, removed one product with an incorrect listing, and validated that lowest ≤ price ≤ highest and price ≤ MRP. |
| **3. SQL (MySQL)** | Loaded data into `price_snapshot`; calculated advertised and real discounts, category averages, top 5 gaps and verdicts using `CASE` and `GROUP BY`. |
| **4. Python** | Rebuilt the calculations with Pandas and NumPy, ran data quality checks, and created charts with Matplotlib. |
| **5. Excel dashboard** | Exported the SQL output to CSV, imported it into Excel with Power Query, and built a dashboard with KPI cards and 4 charts. |
| **6. Hypothesis testing** | Ran Wilcoxon signed-rank, Mann-Whitney U and binomial tests on the discount findings. |
| **7. SQL AI assistant** | Built a Streamlit app that uses the Gemini API to turn English questions into SELECT queries. |

### 🐬Sample SQL

```sql
SELECT verdict, COUNT(*) AS products
FROM (
    SELECT CASE
        WHEN price >= mrp THEN 'No discount'
        WHEN (avg_90d - price) / avg_90d >= 0.5 * (mrp - price) / mrp THEN 'Genuine'
        WHEN (avg_90d - price) / avg_90d >= 0.2 * (mrp - price) / mrp THEN 'Partly genuine'
        ELSE 'Misleading'
    END AS verdict
    FROM price_snapshot
) t
GROUP BY verdict;
```
## 🤖 SQL AI Assistant

Ask a question in plain English. Gemini writes a MySQL query, and the Streamlit app runs it and shows the result. Only SELECT queries are allowed.

![App](app_sql.png)

**Run it:** `pip install -r requirements.txt`, add a `.env` file (GEMINI_API_KEY, MODEL, DB_USER, DB_PASSWORD, DB_NAME), then `streamlit run app.py`
---

## 🛠️Tools

| | |
|---|---|
| **Database** | MySQL, MySQL Workbench |
| **Analysis** | Python (Pandas, NumPy, Matplotlib), Jupyter Notebook |
| **Dashboard** | Excel (Power Query, formulas, charts) |
| **Data sources** | Amazon.in product pages, Keepa price history |
| Statistics | Hypothesis testing (Wilcoxon, Mann-Whitney U, Binomial) |
| AI | Gemini API, Streamlit |
---

## 🙌Limitations

This is an independent project, and the results should be read with these points in mind:

- **AI queries can be wrong.** Check the generated SQL before trusting a result.
- **Single-day snapshot.** Prices were collected on 04-Dec-2026. Price history comes from Keepa rather than daily tracking.
- **Small sample.** 33 products from one marketplace (Amazon.in). The results do not describe all of Amazon.
- **Reference price.** The 90-day average is used as the "usual" price. A different reference (for example the 30-day lowest) would give different numbers.
- **Assumed thresholds.** The Genuine, Partly genuine and Misleading cut-offs are assumptions.
- **Not a live connection.** SQL results were exported as CSV and imported into Excel. The dashboard does not query MySQL directly.

---

## 😀About

Built by **Kugan J** as an independent data analytics project.

[LinkedIn](https://www.linkedin.com/in/kugan-j/) &nbsp;|&nbsp; [GitHub](https://github.com/kugan-29) &nbsp;|&nbsp; [Portfolio](https://kugan-29.github.io/portfolio/)

<sub>Prices and discounts change frequently. All figures reflect the data collected on 04-Dec-2026.</sub>
