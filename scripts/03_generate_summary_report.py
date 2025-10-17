"""
    Reads cleaned healthcare data, performs summarization, 
    and generates an automated Excel report with key metrics.
"""

import pandas as pd
from datetime import datetime
import os

# --- Step 1: Load cleaned dataset ---
input_file = "outputs/merged_health_data.csv"
if not os.path.exists(input_file):
    raise FileNotFoundError("Cleaned dataset not found. Run 01_clean_merge_data.R first.")

df = pd.read_csv(input_file)

# --- Step 2: Basic validation ---
print(f"✅ Loaded {len(df):,} records with {len(df.columns)} columns")

# --- Step 3: Compute key metrics ---
summary_state = (
    df.groupby("state")
    .agg(
        total_claims=("claim_id", "count"),
        avg_payment=("amount_paid", "mean"),
        avg_stay=("length_of_stay", "mean")
    )
    .reset_index()
)

summary_specialty = (
    df.groupby("specialty")
    .agg(
        total_claims=("claim_id", "count"),
        avg_payment=("amount_paid", "mean")
    )
    .reset_index()
)

summary_agegroup = (
    df.groupby("age_group")
    .agg(
        total_claims=("claim_id", "count"),
        avg_payment=("amount_paid", "mean")
    )
    .reset_index()
)

# --- Step 4: Combine all summaries into an Excel report ---
report_dir = "reports"
os.makedirs(report_dir, exist_ok=True)

timestamp = datetime.now().strftime("%Y%m%d_%H%M")
report_path = os.path.join(report_dir, f"health_summary_report_{timestamp}.xlsx")

with pd.ExcelWriter(report_path, engine="xlsxwriter") as writer:
    summary_state.to_excel(writer, sheet_name="By_State", index=False)
    summary_specialty.to_excel(writer, sheet_name="By_Specialty", index=False)
    summary_agegroup.to_excel(writer, sheet_name="By_AgeGroup", index=False)

print(f"📊 Report generated successfully: {report_path}")

# --- Step 5: Optional plot (optional visual section) ---
try:
    import matplotlib.pyplot as plt

    top_states = summary_state.nlargest(5, "total_claims")
    plt.bar(top_states["state"], top_states["total_claims"], color="skyblue")
    plt.title("Top 5 States by Total Claims")
    plt.xlabel("State")
    plt.ylabel("Total Claims")
    plt.tight_layout()
    plt.savefig(os.path.join(report_dir, "top_states_claims.png"))
    plt.close()

    print("📈 Chart saved: top_states_claims.png")

except ImportError:
    print("matplotlib not installed, skipping plot.")
