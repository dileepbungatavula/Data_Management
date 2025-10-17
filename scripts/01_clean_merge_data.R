# ---------------------------------------------------------------
#   Cleans and merges synthetic healthcare datasets:
#   patients, providers, and claims.
#   Demonstrates realistic data management workflow.
# ---------------------------------------------------------------

library(dplyr)
library(lubridate)

# --- Step 1: Load datasets ---
patients  <- read.csv("data/patients.csv")
providers <- read.csv("data/providers.csv")
claims    <- read.csv("data/claims.csv")

# --- Step 2: Clean patients dataset ---
patients_clean <- patients %>%
  filter(!is.na(patient_id)) %>%
  mutate(
    birth_date = as.Date(birth_date),
    gender = toupper(trimws(gender)),
    state = toupper(trimws(state)),
    age = floor(interval(birth_date, Sys.Date()) / years(1))
  )

# --- Step 3: Clean claims dataset ---
claims_clean <- claims %>%
  filter(!is.na(claim_id)) %>%
  mutate(
    admit_date = as.Date(admit_date),
    discharge_date = as.Date(discharge_date),
    length_of_stay = as.numeric(discharge_date - admit_date),
    diagnosis = trimws(diagnosis)
  ) %>%
  filter(length_of_stay >= 0)   # remove negative stay lengths

# --- Step 4: Clean providers dataset ---
providers_clean <- providers %>%
  mutate(
    provider_name = trimws(provider_name),
    specialty = trimws(specialty)
  )

# --- Step 5: Merge datasets ---
merged_data <- claims_clean %>%
  left_join(patients_clean, by = "patient_id") %>%
  left_join(providers_clean, by = "provider_id")

# --- Step 6: Create derived variables ---
merged_data <- merged_data %>%
  mutate(
    total_payment_flag = ifelse(amount_paid > 10000, "High", "Normal"),
    recent_claim = ifelse(admit_date >= Sys.Date() - 180, 1, 0),
    age_group = case_when(
      age < 18 ~ "Under 18",
      age >= 18 & age < 40 ~ "18-39",
      age >= 40 & age < 65 ~ "40-64",
      age >= 65 ~ "65+",
      TRUE ~ "Unknown"
    )
  )

# --- Step 7: Create summary table ---
summary_table <- merged_data %>%
  group_by(state, gender, specialty) %>%
  summarise(
    total_claims = n(),
    avg_stay = mean(length_of_stay, na.rm = TRUE),
    avg_payment = round(mean(amount_paid, na.rm = TRUE), 2),
    high_payment_cases = sum(total_payment_flag == "High", na.rm = TRUE)
  ) %>%
  arrange(desc(total_claims))

# --- Step 8: Save outputs ---
dir.create("outputs", showWarnings = FALSE)
write.csv(merged_data, "outputs/merged_health_data.csv", row.names = FALSE)
write.csv(summary_table, "outputs/summary_table.csv", row.names = FALSE)

cat("✅ Data cleaning and merge completed successfully!\n")
cat("Output files saved in ./outputs folder\n")
