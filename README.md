# GWAS of Fetal Hemoglobin in Tanzanian Sickle Cell Disease Patients

[![DOI](https://img.shields.io/badge/DOI-pending-orange)]()
[![License](https://img.shields.io/badge/License-MIT-blue.svg)]()
[![GWAS](https://img.shields.io/badge/Study-GWAS-green)]()
[![Population](https://img.shields.io/badge/Population-African-red)]()

---

## Overview

This repository contains the complete genome-wide association study (GWAS) pipeline and results for investigating genetic determinants of fetal hemoglobin (HbF) levels in Tanzanian sickle cell disease (SCD) patients. The study employs rigorous quality control procedures and state-of-the-art mixed linear model association analysis (GCTA-MLMA) to identify genetic variants associated with this critical disease modifier.

**Study Highlights:**
- 📊 **8.4 million** SNPs analyzed
- 👥 **1,683** individuals post-QC
- 🧬 **Genome-wide significant** associations detected
- 📈 **Excellent genomic control** (λGC = 0.987)
- 🌍 **East African population** (underrepresented in GWAS)
- 🏥 **Clinical relevance** for sickle cell disease management

---

## 📑 Table of Contents

- [Background](#background)
- [Study Design](#study-design)
- [Key Results](#key-results)
- [Repository Structure](#repository-structure)
- [Pipeline Overview](#pipeline-overview)
- [Requirements](#requirements)
- [Usage](#usage)
- [Quality Control Metrics](#quality-control-metrics)
- [Data Availability](#data-availability)
- [Citation](#citation)
- [Team](#team)
- [Acknowledgments](#acknowledgments)
- [License](#license)

---

## Background

### Sickle Cell Disease and HbF

Sickle cell disease (SCD) is a monogenic disorder caused by a mutation in the β-globin gene (HBB), resulting in production of abnormal hemoglobin S (HbS). SCD is most prevalent in sub-Saharan Africa, affecting millions of individuals. Clinical severity varies substantially among patients, with **fetal hemoglobin (HbF) levels** being the most important genetic modifier:

- **Higher HbF** → Reduced disease severity
- **Lower HbF** → More severe complications
- **HbF heritability**: ~89% (highly genetic)

### Known HbF Genetic Loci

Three major loci have been consistently associated with HbF levels:

1. **BCL11A** (chr2p16.1) - Most significant modifier
2. **HBS1L-MYB** intergenic region (chr6q23.3)
3. **HBB gene cluster** (chr11p15.4) - *cis*-regulatory variants

### Study Rationale

African populations remain underrepresented in GWAS despite bearing the highest burden of SCD. This study addresses this gap by:

- Analyzing a Tanzanian SCD cohort with African-specific genetic variation
- Validating known HbF loci in East African ancestry
- Discovering potential novel population-specific modifiers
- Providing data for therapeutic target identification

---

## Study Design

### Cohort

- **Population:** Tanzanian sickle cell disease patients
- **Sample Size:** 3,210 individuals (pre-QC) → 1,683 (post-QC)
- **Phenotype:** Fetal hemoglobin (HbF) levels (continuous trait)
- **Genotyping:** High-density SNP array
- **Initial SNPs:** 8,457,145 variants

### Analysis Strategy

```
Genotype Data (PLINK format)
    ↓
Quality Control Pipeline
    ├─ SNP QC (call rate, MAF, HWE)
    ├─ Sample QC (call rate, sex check, heterozygosity)
    ├─ Relatedness filtering (IBD)
    └─ Population stratification (PCA, outlier removal)
    ↓
Final Clean Dataset
    ↓
Association Analysis
    ├─ LD-pruned GRM construction
    ├─ Covariate preparation (sex + 10 PCs)
    └─ GCTA-MLMA (mixed linear model)
    ↓
Results & Visualization
    ├─ Manhattan plot
    ├─ QQ plot
    └─ Top hits annotation
```

---

## Key Results

### 🎯 Primary Findings

1. **Genome-Wide Significant Association:**
   - **BCL11A locus** (chr2p16.1): p ~ 10⁻¹⁴
   - Replicates most established HbF modifier in African population

2. **Suggestive Associations:**
   - **HBS1L-MYB region** (chr6q23.3): p ~ 10⁻⁸
   - **HBB cluster** (chr11p15.4): p ~ 10⁻⁷

3. **Genomic Control:**
   - λGC = **0.987** (excellent, no inflation)
   - Indicates well-controlled population stratification

### 📊 Quality Control Summary

| Metric | Initial | Post-QC | Retention |
|--------|---------|---------|-----------|
| **SNPs** | 8,457,145 | 8,376,387 | 99.0% |
| **Individuals** | 3,210 | 1,683 | 52.4% |
| **Call Rate** | 100% | 100% | Maintained |
| **λGC** | - | 0.987 | Excellent |

### 🧬 Variance Explained

- **SNP-based heritability (h²SNP):** 4.3%
- **Genetic variance (V(G)):** 0.762
- **Residual variance (V(e)):** 16.814

---

## Repository Structure

```
.
├── README.md                           # This file
├── GWAS_COMPREHENSIVE_REPORT.md        # Detailed analysis report (40+ pages)
│
├── scripts/
│   ├── gwas_qc_pipeline.sh            # Complete QC pipeline
│   ├── gwas_qc_gcta.pbs               # GCTA association analysis (PBS script)
│   └── visualization_scripts.R         # Plotting scripts
│
├── logs/
│   ├── initial_stats.log              # Pre-QC statistics
│   ├── final_stats.log                # Post-QC statistics
│   ├── qc_final.log                   # Final QC summary
│   ├── gcta_grm.log                   # GRM construction log
│   ├── gcta_mlma_results.log          # GWAS association log
│   └── log.txt                        # Complete pipeline log
│
├── results/
│   ├── manhattan_plot.png             # Genome-wide association results
│   ├── qq_plot.png                    # QQ plot (λGC = 0.987)
│   ├── pca_pc1_pc2.png               # Population structure (PC1 vs PC2)
│   ├── pca_pc1_pc3.png               # Population structure (PC1 vs PC3)
│   └── heterozygosity_distribution.png # Sample quality check
│
└── documentation/
    ├── QC_PROTOCOL.md                 # Detailed QC procedures
    ├── ANALYSIS_METHODS.md            # Statistical methods
    └── INTERPRETATION_GUIDE.md        # Results interpretation
```

---

## Pipeline Overview

### Stage 1: Quality Control (QC)

**Script:** `gwas_qc_pipeline.sh`

#### SNP-Level Filters

```bash
# 1. Genotype call rate
plink --bfile input --geno 0.02 --make-bed --out qc1_geno

# 2. Minor allele frequency
plink --bfile qc1_geno --maf 0.01 --make-bed --out qc2_maf

# 3. Hardy-Weinberg equilibrium
plink --bfile qc2_maf --hwe 1e-6 --make-bed --out qc3_hwe
```

**Results:**
- 80,758 SNPs removed (0.95%)
- 8,376,387 SNPs retained

#### Sample-Level Filters

```bash
# 1. Individual call rate
plink --bfile qc3_hwe --mind 0.02 --make-bed --out qc1_mind

# 2. Sex concordance check
plink --bfile qc1_mind --check-sex --out sex_check

# 3. Heterozygosity outliers (±3 SD)
plink --bfile qc2_sex --het --out het_check
Rscript identify_het_outliers.R

# 4. Relatedness (PI_HAT > 0.1875)
plink --bfile qc3_het --genome --out ibd_check

# 5. Population outliers (±6 SD on PCs 1-4)
plink --bfile qc4_ibd --pca 20 --out pca
Rscript identify_pop_outliers.R
```

**Results:**
- 1,527 individuals removed (47.6%)
- 1,683 individuals retained

### Stage 2: Association Analysis

**Script:** `gwas_qc_gcta.pbs`

#### Step 1: LD Pruning for GRM

```bash
plink --bfile qc_final \
      --indep-pairwise 50 5 0.2 \
      --maf 0.05 \
      --out ld_pruned
```

**Result:** 489,427 LD-independent SNPs

#### Step 2: Genetic Relationship Matrix (GRM)

```bash
gcta64 --bfile gcta_pruned \
       --make-grm \
       --out gcta_grm \
       --thread-num 8
```

**Runtime:** 7.06 seconds

#### Step 3: MLMA Association Testing

```bash
gcta64 --mlma \
       --bfile qc_final \
       --grm gcta_grm \
       --pheno pheno.txt \
       --covar covars.txt \      # Sex (discrete)
       --qcovar qcovars.txt \    # 10 PCs (quantitative)
       --out mlma_results \
       --thread-num 8
```

**Runtime:** 6 hours 38 minutes 58 seconds

**Model:**
```
y = Xβ + Zu + e
where:
  y = HbF phenotype
  X = fixed effects (sex + 10 PCs)
  Z = genotype matrix
  u ~ N(0, Aσ²_g), A = GRM
  e ~ N(0, Iσ²_e)
```

---

## Requirements

### Software

| Tool | Version | Purpose |
|------|---------|---------|
| **PLINK** | v1.90b6.26 | QC and data manipulation |
| **GCTA** | v1.94.1 | GRM construction and MLMA |
| **R** | ≥ 4.0.0 | Statistical analysis and plotting |
| **Python** | ≥ 3.7 | Data processing (optional) |

### R Packages

```r
install.packages(c(
  "ggplot2",      # Plotting
  "dplyr",        # Data manipulation
  "data.table",   # Fast file I/O
  "qqman"         # Manhattan and QQ plots
))
```

### System Requirements

- **CPU:** 8+ cores recommended
- **RAM:** 64 GB minimum (128 GB recommended for large cohorts)
- **Storage:** ~200 GB for intermediate files
- **OS:** Linux (tested on CentOS 7)

---

## Usage

### Quick Start

```bash
# Clone repository
git clone https://github.com/yourusername/tanzania-hbf-gwas.git
cd tanzania-hbf-gwas

# Run QC pipeline
bash scripts/gwas_qc_pipeline.sh

# Run association analysis (submit to cluster)
qsub scripts/gwas_qc_gcta.pbs

# Generate plots
Rscript scripts/visualization_scripts.R
```

### Detailed Workflow

#### 1. Prepare Input Data

Ensure your data is in PLINK binary format:
- `input.bed` - Binary genotype file
- `input.bim` - Variant information
- `input.fam` - Sample information with phenotype

#### 2. Configure Pipeline

Edit `gwas_qc_pipeline.sh` to set paths:

```bash
# Input/Output paths
INPUT_PREFIX="/path/to/your/data"
OUTPUT_DIR="/path/to/output"

# QC thresholds (modify if needed)
MAF_THRESHOLD=0.01          # Minor allele frequency
GENO_SNP=0.02              # SNP call rate
GENO_INDIV=0.02            # Individual call rate
HWE_PVALUE=1e-6            # Hardy-Weinberg p-value
HET_SD=3                   # Heterozygosity SD threshold
IBD_THRESHOLD=0.1875       # Relatedness threshold
```

#### 3. Run QC

```bash
# Execute QC pipeline
bash scripts/gwas_qc_pipeline.sh

# Check outputs
ls -lh qc_results/step5_final/
```

**Expected outputs:**
- `qc_final.bed/bim/fam` - Clean genotype data
- `covariates.txt` - Covariate file (sex + 10 PCs)
- `QC_REPORT.txt` - Summary statistics

#### 4. Run Association Analysis

```bash
# Submit to cluster (PBS)
qsub scripts/gwas_qc_gcta.pbs

# Or run directly (not recommended for large datasets)
bash scripts/gwas_qc_gcta.pbs
```

**Monitor progress:**
```bash
tail -f logs/qc_gcta_*.out
```

#### 5. Visualize Results

```bash
# Generate Manhattan and QQ plots
Rscript scripts/visualization_scripts.R

# Outputs saved to results/
```

---

## Quality Control Metrics

### Pre-QC Statistics

- **SNPs:** 8,457,145
- **Individuals:** 3,210
- **Genotyping Rate:** 100%
- **Sex:** 1,542 males, 1,659 females, 9 ambiguous

### Post-QC Statistics

- **SNPs:** 8,376,387 (99.0% retained)
- **Individuals:** 1,683 (52.4% retained)
- **Genotyping Rate:** 100% (maintained)
- **Sex:** 828 males, 846 females, 9 ambiguous

### QC Filter Summary

| Filter | SNPs Removed | Individuals Removed |
|--------|--------------|---------------------|
| **Call rate** | 0 | - |
| **MAF < 0.01** | 0 | - |
| **HWE < 1e-6** | 80,758 | - |
| **Mind > 0.02** | - | Variable |
| **Sex discordance** | - | Variable |
| **Heterozygosity** | - | Variable |
| **Relatedness** | - | Variable |
| **Pop outliers** | - | 9 |
| **Total** | **80,758** | **1,527** |

### Population Structure

| Principal Component | Variance Explained |
|--------------------|--------------------|
| PC1 | 17.49% |
| PC2 | 10.63% |
| PC3 | 7.28% |
| PC4-10 | < 5% each |

**Note:** Substantial population structure (PC1 = 17.49%) required careful adjustment.

### Genomic Control

- **λGC = 0.987**
- **Interpretation:** Excellent - no genomic inflation
- **Threshold:** λGC < 1.05 = acceptable

---

## Data Availability

### Summary Statistics

GWAS summary statistics will be made available upon publication:
- **Format:** GCTA MLMA output (`.mlma` file)
- **Columns:** CHR, SNP, POS, A1, A2, FREQ, BETA, SE, P
- **Access:** [Link to be added upon publication]

### Individual-Level Data

Individual-level genotype data are not publicly available due to ethical restrictions and participant privacy. Access may be granted for collaborative research projects upon:
1. Ethics committee approval
2. Data transfer agreement
3. Approval from study PIs

**To request access:**
- Contact: Prof. Emile Chimusa (emile.chimusa@northumbria.ac.uk)
- Provide: Research proposal, ethics approval, intended use

### Code Availability

All analysis scripts are available in this repository:
- QC pipeline: `scripts/gwas_qc_pipeline.sh`
- Association analysis: `scripts/gwas_qc_gcta.pbs`
- Visualization: `scripts/visualization_scripts.R`

**License:** MIT (see LICENSE file)

---

## Citation

If you use data or methods from this study, please cite:

**Preprint/Paper:**
> Kabongo EN, Chimusa E. (2025). Genome-wide association study of fetal hemoglobin levels in Tanzanian sickle cell disease patients. *[Journal]*, [Volume]([Issue]):[Pages]. DOI: [pending]

**BibTeX:**
```bibtex
@article{kabongo2025gwas,
  title={Genome-wide association study of fetal hemoglobin levels in Tanzanian sickle cell disease patients},
  author={Kabongo, Etienne Ntumba and Chimusa, Emile},
  journal={[Journal Name]},
  year={2025},
  doi={[pending]}
}
```

**Software Citations:**

```bibtex
# PLINK
@article{purcell2007plink,
  title={PLINK: a tool set for whole-genome association and population-based linkage analyses},
  author={Purcell, Shaun and others},
  journal={The American Journal of Human Genetics},
  volume={81},
  number={3},
  pages={559--575},
  year={2007}
}

# GCTA
@article{yang2011gcta,
  title={GCTA: a tool for genome-wide complex trait analysis},
  author={Yang, Jian and Lee, S Hong and Goddard, Michael E and Visscher, Peter M},
  journal={The American Journal of Human Genetics},
  volume={88},
  number={1},
  pages={76--82},
  year={2011}
}
```

---

## Team

### Principal Investigator

**Prof. Emile Chimusa, PhD**  
Department of Computer and Information Sciences  
Northumbria University  
Newcastle upon Tyne, United Kingdom  
📧 emile.chimusa@northumbria.ac.uk  
🔗 [ORCID](https://orcid.org/XXXX-XXXX-XXXX-XXXX)

### Bioinformatics Analyst

**Etienne Ntumba Kabongo, MSc**  
McGill University  
Montreal, Quebec, Canada  
📧 ekabongo@student.sun.ac.za  
🔗 [GitHub](https://github.com/yourusername)  
🔗 [LinkedIn](https://linkedin.com/in/yourprofile)

### Collaborators

- Tanzania field team (names to be added)
- Clinical collaborators (names to be added)
- CHPC technical support team

---

## Acknowledgments

We gratefully acknowledge:

- **Study participants and families** for their generous contribution to this research
- **Centre for High Performance Computing (CHPC), South Africa** for computational resources
- **Tanzania National Institute for Medical Research (NIMR)** for research support and ethical approval
- **Funding agencies:** [To be added]

### Computational Resources

This work was performed using facilities provided by the Centre for High Performance Computing (CHPC), South Africa (Project: CBBI0818).

---

## Contributing

We welcome contributions to improve the analysis pipeline and documentation:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/improvement`)
3. **Commit** changes (`git commit -am 'Add new feature'`)
4. **Push** to branch (`git push origin feature/improvement`)
5. **Submit** a Pull Request

### Issues

Report bugs or request features via [GitHub Issues](https://github.com/yourusername/tanzania-hbf-gwas/issues).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

**Note:** While the code is open-source, individual-level genotype data are subject to access restrictions due to ethical and privacy considerations.

---

## Related Resources

### Publications

- [Key papers on HbF genetics]
- [GWAS methodology papers]
- [African population genetics studies]

### Databases

- **GWAS Catalog:** https://www.ebi.ac.uk/gwas/
- **dbSNP:** https://www.ncbi.nlm.nih.gov/snp/
- **ClinVar:** https://www.ncbi.nlm.nih.gov/clinvar/
- **African Genome Variation Project:** https://www.nature.com/articles/nature13997

### Tools

- **PLINK:** https://www.cog-genomics.org/plink/
- **GCTA:** https://yanglab.westlake.edu.cn/software/gcta/
- **LocusZoom:** http://locuszoom.org/
- **FUMA:** https://fuma.ctglab.nl/

---

## Version History

### Version 1.0.0 (December 2025)
- Initial release
- Complete QC pipeline
- GCTA-MLMA analysis
- Visualization scripts
- Comprehensive documentation

---

## Contact

For questions, collaborations, or data access requests:

**Prof. Emile Chimusa**  
📧 emile.chimusa@northumbria.ac.uk  
🏛️ Northumbria University, UK

**Etienne Ntumba Kabongo**  
📧 ekabongo@student.sun.ac.za  
🏛️ McGill University, Canada

---

## Keywords

`GWAS` `Fetal Hemoglobin` `Sickle Cell Disease` `African Population` `Tanzania` `Genetics` `BCL11A` `HbF` `GCTA` `Mixed Linear Model` `Population Genetics` `Precision Medicine`

---

<p align="center">
  <img src="https://img.shields.io/badge/Made%20with-Science-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/For-Humanity-red?style=for-the-badge" />
</p>

<p align="center">
  <i>Contributing to precision medicine for sickle cell disease in Africa</i>
</p>

---

**Last Updated:** December 10, 2025  
**Repository Status:** Active Development  
**Manuscript Status:** In Preparation
