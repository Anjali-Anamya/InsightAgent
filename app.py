from config import (
    APP_NAME,
    APP_VERSION,
    SUPPORTED_FILE_TYPES,
    MAX_PREVIEW_ROWS,
)
import streamlit as st


# ---------------------------------------------------------
# Page configuration
# ---------------------------------------------------------

st.set_page_config(
    page_title=APP_NAME,
    page_icon="🔎",
    layout="wide"
)
st.caption(f"Version {APP_VERSION}")

# ---------------------------------------------------------
# Header
# ---------------------------------------------------------

st.title("🔎 InsightAgent")
st.subheader("AI-Powered Business Intelligence Analyst")

st.write(
    "Upload your business data and ask questions about your business."
)


# ---------------------------------------------------------
# File Upload
# ---------------------------------------------------------

import pandas as pd

st.header("1. Upload your business data")

uploaded_file = st.file_uploader(
    "Upload a CSV or Excel file",
    type=SUPPORTED_FILE_TYPES
)

if uploaded_file is not None:

    if uploaded_file.name.endswith(".csv"):
        df = pd.read_csv(uploaded_file)
    else:
        df = pd.read_excel(uploaded_file)

    st.success("Dataset uploaded successfully!")

    st.write(f"Rows: {df.shape[0]:,}")
    st.write(f"Columns: {df.shape[1]:,}")

    st.subheader("Data Preview")

    st.dataframe(df.head(MAX_PREVIEW_ROWS))


# ---------------------------------------------------------
# Question
# ---------------------------------------------------------

st.header("2. Ask InsightAgent")

question = st.text_input(
    "What would you like to know?",
    placeholder="Example: Why did revenue decrease?"
)


# ---------------------------------------------------------
# Analyze button
# ---------------------------------------------------------

if st.button("🔍 Analyze"):

    if uploaded_file is None:
        st.warning("Please upload a dataset first.")

    elif not question:
        st.warning("Please enter a business question.")

    else:
        st.success("Your question has been received!")

        st.info(
            "AI analysis will be connected in a later phase."
        )