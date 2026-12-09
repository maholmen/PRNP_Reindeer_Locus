library(ape)

setwd("/mnt/project/CWD_reindeer/maholmen_phd/PAPER3/test_without_CWD+")

# Read mash triangle file
lines <- readLines("representatives_mash.dist")

n <- as.integer(lines[1])

labels <- vector("character", n)
mat <- matrix(0, n, n)

for(i in seq_len(n)) {
  
  x <- strsplit(trimws(lines[i + 1]), "\\s+")[[1]]
  
  labels[i] <- x[1]
  
  if(length(x) > 1)
    mat[i, 1:(length(x)-1)] <- as.numeric(x[-1])
}

# fill upper triangle
mat[upper.tri(mat)] <- t(mat)[upper.tri(mat)]

rownames(mat) <- labels
colnames(mat) <- labels

d <- as.dist(mat)

# Neighbor-Joining tree
tree <- nj(d)

# change tip.label to remove .fa
tree$tip.label <- sub("\\.fa$", "", tree$tip.label)

highlight_tips <- c("225Y.1", "2M129S169M.1", "225Y.2", "176D.1", "wt.1",
                    "wt.3", "wt.11")

tipcols <- ifelse(tree$tip.label %in% highlight_tips,
                  "red", "black")

plot(tree,
     type = "radial",
     tip.color = tipcols,
     cex = 0.4,
     no.margin = TRUE)



#write.tree(tree, "mash_tree.nwk")