import os
import pandas as pd
import mysql.connector
import streamlit as st
from dotenv import load_dotenv
from google import genai

load_dotenv()
client = genai.Client(api_key=os.getenv("GEMINI_API_KEY"))

SCHEMA = """
MySQL table: price_snapshot(product_id, product_name, category, mrp, price, avg_90d, low_90d, high_90d, snapshot_date)
category values: 'Electronics', 'Home Appliances', 'Fashion'
advertised discount % = (mrp - price) / mrp * 100
real discount % = (avg_90d - price) / avg_90d * 100
inflation gap = advertised % - real %
"""
RULES = ("Write ONE MySQL SELECT query only. No explanation, no markdown. "
         "Round percentages to 1 decimal. For product questions, always return "
         "product_id, product_name and the value used for ranking.")

def make_sql(q):
    r = client.models.generate_content(
        model=os.getenv("MODEL"), contents=f"{SCHEMA}\n{RULES}\n\nQuestion: {q}")
    return r.text.replace("```sql", "").replace("```", "").strip().rstrip(";")

def run_sql(sql):
    if not sql.lower().startswith("select") or ";" in sql:
        raise ValueError("Only a single SELECT query is allowed")
    conn = mysql.connector.connect(
        host="localhost", user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"), database=os.getenv("DB_NAME"))
    try:
        cur = conn.cursor()
        cur.execute(sql)
        return pd.DataFrame(cur.fetchall(), columns=cur.column_names)
    finally:
        conn.close()

st.title("E-commerce SQL AI Assistant")
q = st.text_input("Ask a question about the prices")

if q:
    try:
        sql = make_sql(q)
        st.code(sql, language="sql")
        st.dataframe(run_sql(sql))
    except Exception as e:
        st.error(f"Error: {e}")