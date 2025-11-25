# Due to the entry level of Python so I am not confidence about the result
# So I will use R as my fav language to handle this task and compare with the output with Python
# Activate environment that already have R: mamba activate sc_bao

# Load libraries
library(tidyverse) # Cover all of belows, if not, can run separately by uncomment this
# library(readr)
# library(dplyr) 

# Config: Define path 
source_dir <- '/mnt/18T/chibao/curate/data/Exercise1'
input <- 'GSE83338_FPKM.txt'
output <- 'GSE83338_FPKM_transposed_R.tsv'

input_path <- file.path(source_dir, input)
output_path <- file.path(source_dir, output)

cat('Staring to do the task')
cat('Load/Read TXT file from', input_path, '\n')

# Load/Read the data
# Some explanation about this set up
  # header = TRUE means the first row contains column names (I mean 'SAMPLE_IDs)
  # row.names = 1 means the first columns contains row names (I mean 'GENE_IDs') 
  # sep = \'t' means tab-separated
  # check.names = FALSE to prevent from automatically modified
data <- read.table(input_path, header = TRUE, row.names = 1, sep = '\t', check.names = FALSE)

# Check org dims (if prefered)
cat('Original dims', dim(data), '(Rows: Genes, Columns: Samples)\n')

# Transpose data 
data_transposed <- t(data)

# Check transposed dims (if prefered)
cat('Transposed dims', dim(data_transposed), '(Rows: Samples, Columns: Genes)\n')

# Save to TSV file as required 
write.table(data_transposed, file = output_path, sep = '\t', quote = FALSE, col.names = NA)

# Check saved 
cat('Transposed data are carefully saved to', output_path, '\n')
