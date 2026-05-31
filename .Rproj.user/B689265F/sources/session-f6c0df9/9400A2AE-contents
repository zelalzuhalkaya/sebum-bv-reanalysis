# --- Faz 2.1: MAF sütunlarını sınıflandır ---

# Tüm sütun adları
all_cols <- names(maf)
cat("Toplam sütun:", length(all_cols), "\n\n")

# Sütun tiplerine bak — metabolit metadata vs sample columns
# Sample sütunları genelde ".mzmL" ile bitiyor (QC001.mzmL gibi)
sample_cols <- grep("\\.mzmL$|\\.mzML$", all_cols, value = TRUE, ignore.case = TRUE)
meta_cols   <- setdiff(all_cols, sample_cols)

cat("=== Metadata sütunları (", length(meta_cols), ") ===\n")
print(meta_cols)

cat("\n=== Sample sütunları (", length(sample_cols), ") ===\n")
cat("İlk 5:\n")
print(head(sample_cols, 5))
cat("\nSon 5:\n")
print(tail(sample_cols, 5))

# QC sayısı
qc_cols     <- grep("^QC", sample_cols, value = TRUE)
nonqc_cols  <- setdiff(sample_cols, qc_cols)

cat("\n=== Sample türleri ===\n")
cat("QC sütunları:", length(qc_cols), "\n")
cat("Hasta/kontrol sütunları:", length(nonqc_cols), "\n")
cat("Toplam sample:", length(sample_cols), "\n")
# --- Faz 2.2: Sample isim eşleşmesi ---

# Sample sheet'teki sample isimleri
sample_sheet_names <- samples$`Source Name`
cat("Sample sheet'te ilk 5 isim:\n")
print(head(sample_sheet_names, 5))
cat("\nSample sheet'te son 5 isim:\n")
print(tail(sample_sheet_names, 5))
cat("\nUnique sample sheet isimleri:", length(unique(sample_sheet_names)), "\n")

# Assay sheet'teki sample isimleri (genelde MAF'a daha yakın)
assay_sample_names <- assay$`Sample Name`
cat("\n\nAssay sheet'te ilk 5 isim:\n")
print(head(assay_sample_names, 5))
cat("\nAssay sheet'te son 5 isim:\n")
print(tail(assay_sample_names, 5))

# MAF sample sütunlarını ".mzmL" ekinden temizleyelim
maf_sample_ids <- gsub("\\.mzmL$|\\.mzML$", "", sample_cols, ignore.case = TRUE)
cat("\n\nMAF sample isimleri (temizlenmiş, ilk 5):\n")
print(head(maf_sample_ids, 5))
cat("\nMAF sample isimleri (temizlenmiş, son 5):\n")
print(tail(maf_sample_ids, 5))

# Eşleşme kontrolü: MAF isimleri assay sheet'te var mı?
match_assay <- sum(maf_sample_ids %in% assay_sample_names)
match_sample <- sum(maf_sample_ids %in% sample_sheet_names)

cat("\n\n=== EŞLEŞME KONTROL ===\n")
cat("MAF isimleri assay sheet'te bulunan:", match_assay, "/", length(maf_sample_ids), "\n")
cat("MAF isimleri sample sheet'te bulunan:", match_sample, "/", length(maf_sample_ids), "\n")