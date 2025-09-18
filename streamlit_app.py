import streamlit as st
import subprocess
import json
import pandas as pd

st.title("Prolog-based Student Course Advisor")

# Inputs
pl_file = st.text_input("Path to Prolog file (course_advisor.pl)", "course_advisor.pl")
percentage = st.slider("Percentage / Score", 0, 100, 60)
interests = st.multiselect("Interests", ["ai","data_science","web","cloud","security","networking",
                                         "systems","software","mobile","electronics","iot",
                                         "blockchain","graphics","design","biology","management"])
goals = st.multiselect("Future goals / Career paths", ["ml_engineer","research","web_dev",
                                                      "fullstack","db_admin","data_engineer",
                                                      "cloud_architect","devops","security_engineer",
                                                      "network_admin","sys_admin","developer",
                                                      "android_dev","ios_dev","policy","robotics_engineer",
                                                      "iot_engineer","embedded_dev","blockchain_dev",
                                                      "game_dev","uiux_designer","analyst","bi_engineer",
                                                      "qa_engineer","dsp_engineer","entrepreneur",
                                                      "hpc_engineer","animation","healthcare_ai"])

if st.button("Get Recommendations"):
    try:
        cmd = ["swipl", "-q", "-g", f"consult('{pl_file}'), recommend_json({percentage}, {interests}, {goals}), halt."]
        result = subprocess.run(cmd, capture_output=True, text=True)

        if result.stdout.strip():
            try:
                recommendations = json.loads(result.stdout.strip())
                df = pd.DataFrame(recommendations)
                st.success("Recommendations:")
                st.table(df)
                csv = df.to_csv(index=False).encode("utf-8")
                st.download_button("Download CSV", csv, "recommendations.csv", "text/csv")
            except Exception as e:
                st.error(f"Failed to parse Prolog output: {e}")
                st.text(result.stdout)
        else:
            st.error("No output returned (check Prolog rules).")
            st.text(result.stderr)
    except Exception as e:
        st.error(f"Error running Prolog: {e}")
