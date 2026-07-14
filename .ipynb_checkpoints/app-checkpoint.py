import streamlit as st
import pickle
import numpy as np

# ==========================================
# LOAD MODEL + ENCODERS
# ==========================================

model = pickle.load(open("disease_model.pkl", "rb"))

state_le = pickle.load(open("state_encoder.pkl", "rb"))
district_le = pickle.load(open("district_encoder.pkl", "rb"))
disease_le = pickle.load(open("disease_encoder.pkl", "rb"))


# ==========================================
# PAGE SETTINGS
# ==========================================

st.set_page_config(
    page_title="Disease Outbreak Prediction",
    page_icon="🇮🇳",
    layout="centered"
)

st.title("🇮🇳 Disease Outbreak Prediction System")
st.subheader("AI-Based Early Warning System")
st.write("Predict disease outbreak risk anywhere in India")

st.markdown("---")


# ==========================================
# INPUTS
# ==========================================

state_name = st.selectbox(
    "Select State",
    state_le.classes_
)

district_name = st.selectbox(
    "Select District",
    district_le.classes_
)

disease_name = st.selectbox(
    "Select Disease",
    disease_le.classes_
)

deaths = st.number_input(
    "Enter Number of Deaths",
    min_value=0,
    step=1
)

month = st.selectbox(
    "Select Month",
    [1,2,3,4,5,6,7,8,9,10,11,12]
)

week = st.slider(
    "Select Week Number",
    1,
    53
)

year = st.selectbox(
    "Select Year",
    [2023, 2024, 2025, 2026]
)

day = st.slider(
    "Select Day",
    1,
    31
)

st.markdown("---")


# ==========================================
# PREDICTION
# ==========================================

if st.button("Predict Outbreak"):

    # encode selected values
    state = state_le.transform([state_name])[0]
    district = district_le.transform([district_name])[0]
    disease = disease_le.transform([disease_name])[0]

    # input array
    input_data = np.array([[
        state,
        district,
        disease,
        deaths,
        month,
        week,
        year,
        day
    ]])

    prediction = model.predict(input_data)[0]

    st.subheader("Prediction Result")

    if prediction == 0:
        st.success("✅ LOW Outbreak Risk")
        st.write("Situation is stable.")

    elif prediction == 1:
        st.warning("⚠ MEDIUM Outbreak Risk")
        st.write("Monitor closely and prepare resources.")

    else:
        st.error("🚨 HIGH Outbreak Risk")
        st.write("Immediate action required!")