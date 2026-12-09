library(ape)
library(pegas)
library(dplyr)
library(tidyr)
library(stringr)

setwd("/mnt/project/CWD_reindeer/maholmen_phd/PAPER3/test_without_CWD+/mafft")

dna <- read.dna("all_sequences.aln.fa",
                format = "fasta")

#remove "chromosome XXX" from name
rownames(dna) <- sub(".*\\|", "", rownames(dna))

# add genotype based on geno file created from "mapping_genotype.R"
idx <- match(rownames(dna), geno$NewSample)

rownames(dna) <- paste(
  geno$Label2[idx],
  rownames(dna),
  sep = "."
)

#rownames(dna)[1:10]

#collaps identical haplotype members
haps <- haplotype(dna)

summary(haps)
attributes(haps)

attr(haps, "index")

idx2 <- attr(haps, "index")

idx2[[1]]

labels <- rownames(dna)
labels[idx2[[2]]]

idx <- attr(haps, "index")

stack(setNames(attr(haps, "index"),
               paste0("H", seq_along(attr(haps, "index")))))

str(attr(haps, "index"), max.level = 1)

idx <- attr(haps, "index")

hap_table <- data.frame(
  Haplotype = paste0("H", seq_along(idx)),
  N = sapply(idx, length),
  Members = sapply(idx, function(x)
    paste(rownames(dna)[x], collapse = "; "))
)

head(hap_table)



population_summary <- hap_table %>%
  separate_rows(Members, sep = ";") %>%
  mutate(
    Members = str_trim(Members),
    population = str_extract(
      Members,
      "(?<=\\.)(NOC|FI|FR|IC|LO|VA|RH|HV|KT|ST|R)(?=[_0-9])"
    )
  ) %>%
  count(Haplotype, population, name = "number")

population_per_haplotype <- population_summary %>%
  group_by(Haplotype) %>%
  summarise(
    populations = paste(sort(unique(population)), collapse = ", "),
    .groups = "drop"
  )


hap_representatives <- data.frame(
  Haplotype = paste0("H", seq_along(idx)),
  Representative = sapply(idx, function(x) rownames(dna)[x[1]])
)

head(hap_representatives)


hap_representatives$allele <- sub("\\..*", "", hap_representatives$Representative)
hap_representatives$fasta <- paste0(sub("^[^.]*\\.", "", hap_representatives$Representative), ".fa")


## some specific change that were not catched in the codes
hap_representatives$allele[6] <- "wt.6G>A"
hap_representatives$fasta[6] <- "FI_04.hap.2.fa"
hap_representatives$allele[58] <- "225Y.6G>A"
hap_representatives$Representative[58] <- "225Y.6G>A.NOC_8.hap.1"


# create allele number 
hap_representatives <- hap_representatives %>%
  group_by(allele) %>%
  mutate(allele_number = paste0(allele, ".", row_number())) %>%
  ungroup()


# save to directory of fasta files
write.csv(hap_representatives, "/mnt/project/CWD_reindeer/maholmen_phd/PAPER3/test_without_CWD+/VCF/FASTA_LOCUS/allele_table.csv", row.names = FALSE)
