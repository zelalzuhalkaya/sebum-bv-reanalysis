# --- Faz 2.6: İmputasyon ve grup bilgisini eşleştir ---

library(ropls)

# 1. Zero imputation: her feature için min(non-zero)/2 koy
impute_half_min <- function(mat) {
  for (j in 1:ncol(mat)) {
    nonzero_vals <- mat[mat[, j] > 0, j]
    if (length(nonzero_vals) > 0) {
      min_val <- min(nonzero_vals)
      mat[mat[, j] == 0, j] <- min_val / 2
    }
  }
  return(mat)
}

intensity_imputed <- impute_half_min(intensity_filtered)
cat("İmputasyon öncesi sıfır:", sum(intensity_filtered == 0), "\n")
cat("İmputasyon sonrası sıfır:", sum(intensity_imputed == 0), "\n")

# 2. Log10 dönüşümü (intensity verileri sağa çarpık, log normalleştirir)
intensity_log <- log10(intensity_imputed)

# 3. Grup bilgisi: sample sheet ve assay sheet ISA-Tab konvansiyonuna göre 
#    aynı satır sırasında olmalı. Önce bunu doğrulayalım.

cat("\n=== Satır eşleşmesi doğrulama ===\n")
cat("İlk 5 (assay Sample Name vs samples Factor[Group]):\n")
print(tibble(
  assay_name = head(assay$`Sample Name`, 5),
  group = head(samples$`Factor Value[Group]`, 5)
))

cat("\nSon 5:\n")
print(tibble(
  assay_name = tail(assay$`Sample Name`, 5),
  group = tail(samples$`Factor Value[Group]`, 5)
))

# 4. Grup lookup tablosu oluştur
group_lookup <- tibble(
  sample_id = assay$`Sample Name`,
  disease = samples$`Factor Value[Disease]`,
  group = samples$`Factor Value[Group]`
)

# 5. MAF row order'ına göre group bilgisini eşle
sample_ids_in_maf <- rownames(intensity_log)
group_info <- group_lookup[match(sample_ids_in_maf, group_lookup$sample_id), ]

cat("\n=== Eşleşme sonrası ===\n")
cat("Group bilgisi eksik olan örnek:", sum(is.na(group_info$group)), "\n")
cat("\nGroup dağılımı:\n")
print(table(group_info$group, useNA = "ifany"))
# --- Faz 2.7: PCA ---

# 1. QC090 için group override (QC prefix'inden tanı)
qc_mask <- grepl("^QC", sample_ids_in_maf) & is.na(group_info$group)
group_info$group[qc_mask]   <- "Quality Control"
group_info$disease[qc_mask] <- "Quality Control"

cat("Override sonrası NA:", sum(is.na(group_info$group)), "\n")

# 2. PCA çalıştır (Sinclair'in yaptığı gibi: auto-scaling)
pca_model <- opls(intensity_log, 
                  predI    = 5,           # 5 PC hesapla
                  scaleC   = "standard",  # auto-scaling (= unit variance)
                  info.txtC = "none",
                  fig.pdfC  = "none")

# 3. Varyans açıklaması
r2x <- pca_model@modelDF$R2X
cat("\n=== PCA varyans açıklaması ===\n")
cat("PC1:", round(r2x[1] * 100, 2), "%\n")
cat("PC2:", round(r2x[2] * 100, 2), "%\n")
cat("PC3:", round(r2x[3] * 100, 2), "%\n")
cat("İlk 5 PC toplam:", round(sum(r2x[1:5]) * 100, 2), "%\n")

# 4. Scores tablosu oluştur (PC1 ve PC2 koordinatları)
scores <- as.data.frame(pca_model@scoreMN[, 1:2])
colnames(scores) <- c("PC1", "PC2")
scores$sample_id <- rownames(scores)
scores$group     <- group_info$group

# 5. Görselleştirme
group_colors <- c(
  "Quality Control"                       = "gray60",
  "Control Group"                         = "#2E86AB",
  "Parkinson's Disease not on Medication" = "#E63946",
  "Parkinson's Disease on Medication"     = "#F4A261"
)

pca_plot <- ggplot(scores, aes(x = PC1, y = PC2, color = group)) +
  geom_point(size = 2.5, alpha = 0.75) +
  scale_color_manual(values = group_colors) +
  labs(
    title = "PCA: MTBLS2266 sebum metabolomics",
    subtitle = paste0("Filtered features: ", ncol(intensity_log), 
                      " | Log10-transformed, auto-scaled"),
    x = paste0("PC1 (", round(r2x[1] * 100, 1), "%)"),
    y = paste0("PC2 (", round(r2x[2] * 100, 1), "%)"),
    color = "Group"
  ) +
  theme_minimal(base_size = 11) +
  theme(legend.position = "bottom",
        legend.title = element_text(face = "bold"),
        plot.title   = element_text(face = "bold"))

print(pca_plot)

ggsave("figures/02_pca_initial.png", pca_plot, 
       width = 8, height = 6, dpi = 150)
cat("\nFigür kaydedildi: figures/02_pca_initial.png\n")