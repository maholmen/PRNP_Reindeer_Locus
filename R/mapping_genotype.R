geno_hap1 <- read.table("/mnt/project/CWD_reindeer/maholmen_phd/PAPER3/test_without_CWD+/genotyping/haplotype1_PRNP_labeled.txt",
                   header = TRUE,
                   stringsAsFactors = FALSE)

geno_hap2 <- read.table("/mnt/project/CWD_reindeer/maholmen_phd/PAPER3/test_without_CWD+/genotyping/haplotype2_PRNP_labeled.txt",
                        header = TRUE,
                        stringsAsFactors = FALSE)


geno_hap1 <- geno_hap1[, !names(geno_hap1) %in% "Haplotype"]
geno_hap2 <- geno_hap2[, !names(geno_hap2) %in% "Haplotype"]

geno <- rbind(geno_hap1, geno_hap2)


geno$NewSample <- gsub("_hap([12])$", ".hap.\\1", geno$Sample)

#change to proper names

allele_names <- c(
  A  = "wt",
  A6 = "wt.6G>A",
  B  = "225Y",
  D = "176D",
  E = "2M129S169M",
  E2 = "2M169M",
  E3 = "2M129S",
  E4 = "169M",
  "F" = "207M", 
  B6 = "225Y.6G>A"
)

geno$Label2 <- allele_names[geno$Label]

