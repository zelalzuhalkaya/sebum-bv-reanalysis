library(tidyverse)

# --- Yollar ---
data_dir <- "data/raw/MTBLS2266"

# --- 1. Peak table (MAF) ---
maf <- read_tsv(file.path(data_dir, 
                          "m_MTBLS2266_LC-MS_positive_reverse-phase_metabolite_profiling_v2_maf.tsv"))

cat("\n=== PEAK TABLE (MAF) ===\n")
cat("Boyut:", dim(maf)[1], "feature ×", dim(maf)[2], "sütun\n")
cat("\nİlk 15 sütun adı:\n")
print(names(maf)[1:15])

# --- 2. Sample metadata ---
samples <- read_tsv(file.path(data_dir, "s_MTBLS2266.txt"))

cat("\n=== SAMPLE METADATA ===\n")
cat("Boyut:", dim(samples)[1], "satır ×", dim(samples)[2], "sütun\n")
cat("\nFactor sütunları (grup bilgisi için):\n")
print(grep("Factor", names(samples), value = TRUE))

# --- 3. Assay metadata ---
assay <- read_tsv(file.path(data_dir, 
                            "a_MTBLS2266_LC-MS_positive_reverse-phase_metabolite_profiling.txt"))

cat("\n=== ASSAY METADATA ===\n")
cat("Boyut:", dim(assay)[1], "satır ×", dim(assay)[2], "sütun\n")
# --- 4. Grup yapısını incele ---

cat("\n=== DISEASE FACTOR ===\n")
print(table(samples$`Factor Value[Disease]`, useNA = "ifany"))

cat("\n=== GROUP FACTOR ===\n")
print(table(samples$`Factor Value[Group]`, useNA = "ifany"))

cat("\n=== DISEASE × GROUP CROSS TABLE ===\n")
print(table(samples$`Factor Value[Disease]`, 
            samples$`Factor Value[Group]`, 
            useNA = "ifany"))

cat("\n=== CHARACTERISTICS SÜTUNLARI (demografik bilgi) ===\n")
print(grep("Characteristics", names(samples), value = TRUE))

cat("\n=== İLK 5 SATIRIN ÖNEMLİ SÜTUNLARI ===\n")
samples %>%
  select(`Source Name`, 
         contains("Disease"), 
         contains("Group"),
         contains("Sex"),
         contains("Age")) %>%
  head(5) %>%
  print()