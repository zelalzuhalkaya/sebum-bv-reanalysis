# --- Faz 2.5: QC-tabanlı filtreleme ve CVa hesabı ---

# 1. QC ve sample matrislerini ayır
qc_rows     <- grep("^QC", rownames(intensity_matrix))
qc_matrix   <- intensity_matrix[qc_rows, ]
sample_matrix <- intensity_matrix[-qc_rows, ]

cat("QC matrix:", nrow(qc_matrix), "QC ×", ncol(qc_matrix), "feature\n")
cat("Sample matrix:", nrow(sample_matrix), "sample ×", ncol(sample_matrix), "feature\n")

# 2. Sinclair filtre 1: QC'lerin >%10'unda eksik olan features'ı at
zero_pct_in_qc <- colMeans(qc_matrix == 0)
keep_qc_present <- zero_pct_in_qc <= 0.10  # QC'lerin %90'ında var
cat("\nQC %90 mevcut filtresi sonrası:", sum(keep_qc_present), "feature kaldı\n")

# 3. Sinclair filtre 2: QC'lerde RSD <%20 (CVa hesabı budur!)
# Sıfırları NA yapıp non-zero ortalama/sd hesaplayalım
qc_for_rsd <- qc_matrix
qc_for_rsd[qc_for_rsd == 0] <- NA

qc_mean <- apply(qc_for_rsd, 2, mean, na.rm = TRUE)
qc_sd   <- apply(qc_for_rsd, 2, sd,   na.rm = TRUE)
qc_rsd  <- (qc_sd / qc_mean) * 100   # Bu CVa (analitik varyasyon, %)

keep_rsd <- !is.na(qc_rsd) & qc_rsd <= 20
cat("QC RSD <%20 filtresi sonrası:", sum(keep_rsd), "feature kaldı\n")

# 4. İki filtreyi birlikte uygula
keep_features <- keep_qc_present & keep_rsd
cat("\n=== FİNAL FİLTRE ===\n")
cat("Başlangıç feature sayısı:", ncol(intensity_matrix), "\n")
cat("Filtreden geçen:", sum(keep_features), "\n")
cat("Sinclair'in yayında:", 6202, "(karşılaştırma)\n")

# 5. Filtrelenmiş matrisleri oluştur
intensity_filtered <- intensity_matrix[, keep_features]
qc_filtered     <- qc_matrix[, keep_features]
sample_filtered <- sample_matrix[, keep_features]
cva_per_feature <- qc_rsd[keep_features]   # filtrelenmiş features için CVa

cat("\n=== CVa (analitik varyasyon) DAĞILIMI ===\n")
cat("Min:    ", round(min(cva_per_feature), 2), "%\n")
cat("Medyan: ", round(median(cva_per_feature), 2), "%\n")
cat("Ortalama:", round(mean(cva_per_feature), 2), "%\n")
cat("Max:    ", round(max(cva_per_feature), 2), "%\n")

# 6. Görselleştir — CVa histogramı
library(ggplot2)
cva_plot <- ggplot(data.frame(cva = cva_per_feature), aes(x = cva)) +
  geom_histogram(bins = 50, fill = "steelblue", color = "white") +
  geom_vline(xintercept = median(cva_per_feature), 
             color = "red", linetype = "dashed") +
  labs(title = "Analitik varyasyon (CVa) dağılımı",
       subtitle = paste0("n = ", length(cva_per_feature), 
                         " features (QC RSD < %20 olanlar)"),
       x = "CVa (%)",
       y = "Feature sayısı") +
  theme_minimal()

print(cva_plot)

# Figürü kaydet
ggsave("figures/01_cva_distribution.png", cva_plot, 
       width = 7, height = 5, dpi = 150)
cat("\nFigür kaydedildi: figures/01_cva_distribution.png\n")