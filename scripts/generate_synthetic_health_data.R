# ---------------------------------------------------------------
# Description:
#   Generates synthetic healthcare datasets for demo purposes.
#   Creates three CSVs: patients, claims, and providers.
# ---------------------------------------------------------------

set.seed(123)

# --- 1. Generate Providers ---
providers <- data.frame(
  provider_id = 1:15,
  provider_name = paste0(
    sample(c("Summit", "Northview", "Riverside", "Unity", "Greenwood",
             "Lakeside", "Evercare", "Mercy", "Wellness", "Maple"),
           15, replace = TRUE),
    " Medical Center"
  ),
  specialty = sample(c("Cardiology", "Endocrinology", "Oncology",
                       "Pediatrics", "Neurology", "General Medicine",
                       "Orthopedics"), 15, replace = TRUE)
)

# --- 2. Generate Patients ---
n_patients <- 1000

patients <- data.frame(
  patient_id = 1:n_patients,
  birth_date = sample(seq(as.Date("1945-01-01"), as.Date("2005-12-31"), by = "day"), n_patients),
  gender = sample(c("M", "F"), n_patients, replace = TRUE),
  state = sample(c("MA", "NY", "CA", "OH", "TX", "IL", "PA", "GA", "MI", "FL"), n_patients, replace = TRUE)
)

# --- 3. Generate Claims ---
n_claims <- 5000

claim_dates <- sample(seq(as.Date("2023-01-01"), as.Date("2024-12-31"), by = "day"), n_claims, replace = TRUE)

claims <- data.frame(
  claim_id = 1001:(1000 + n_claims),
  patient_id = sample(patients$patient_id, n_claims, replace = TRUE),
  provider_id = sample(providers$provider_id, n_claims, replace = TRUE),
  admit_date = claim_dates,
  discharge_date = claim_dates + sample(1:10, n_claims, replace = TRUE),
  diagnosis = sample(c("Hypertension", "Diabetes", "Heart Failure",
                       "Asthma", "Arthritis", "Cancer Screening",
                       "Depression", "Obesity", "COPD", "Kidney Disease"),
                     n_claims, replace = TRUE),
  amount_paid = round(runif(n_claims, 500, 15000), 2)
)

# --- 4. Save to CSV ---
dir.create("data", showWarnings = FALSE)
write.csv(patients, "data/patients.csv", row.names = FALSE)
write.csv(providers, "data/providers.csv", row.names = FALSE)
write.csv(claims, "data/claims.csv", row.names = FALSE)

cat("✅ Synthetic datasets generated successfully in ./data folder\n")
cat("Files created:\n - patients.csv\n - providers.csv\n - claims.csv\n")
