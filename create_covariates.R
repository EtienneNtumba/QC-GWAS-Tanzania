#!/usr/bin/env Rscript
# Charger PCA
pca <- read.table("/mnt/lustre/groups/CBBI0818/TZ/data/qc_results/step4_population/pca.eigenvec", header=FALSE)
colnames(pca) <- c("FID", "IID", paste0("PC", 1:20))

# Charger info de sexe
fam <- read.table("/mnt/lustre/groups/CBBI0818/TZ/data/qc_results/step5_final/qc_final.fam", header=FALSE)
colnames(fam) <- c("FID", "IID", "Father", "Mother", "Sex", "Phenotype")

# Merger
covariates <- merge(pca[, c("FID", "IID", paste0("PC", 1:10))], 
                     fam[, c("FID", "IID", "Sex")], 
                     by=c("FID", "IID"))

# Sauvegarder (format: FID IID Sex PC1 PC2 ... PC10)
write.table(covariates, "/mnt/lustre/groups/CBBI0818/TZ/data/qc_results/step5_final/covariates.txt",
            quote=FALSE, row.names=FALSE, col.names=TRUE)

cat("Fichier de covariables créé avec succès\n")
cat("Colonnes: FID IID Sex PC1-PC10\n")
