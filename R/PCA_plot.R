# set directory to find file
setwd("/mnt/project/CWD_reindeer/maholmen_phd/PAPER3/test_without_CWD+/PCA")

haps <- read.csv(
  "haplotype_strings.csv",
  colClasses = c(
    "character",  # ID
    "character",  # Population
    "character",  # GT
    "character"   # Haplotype
  )
)

hap_mat <- do.call(
  rbind,
  strsplit(haps$Haplotype, "")
)

hap_mat <- apply(hap_mat, 2, as.numeric)

# check that everything is looking good
#nrow(hap_mat)   # number of haplotypes
#ncol(hap_mat)   # number of variant positions

# run PCA
pca <- prcomp(hap_mat, center = TRUE, scale. = TRUE)

# create PCA dataframe
pca_df <- data.frame(
  ID = haps$ID,
  Population = haps$Population,
  GT = haps$GT,
  PC1 = pca$x[,1],
  PC2 = pca$x[,2]
)

library(ggplot2)

ggplot(pca_df,
       aes(PC1, PC2,
           colour = GT)) +
  geom_point(size = 3) +
  theme_bw()
