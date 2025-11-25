#!/bin/bash

# Config  
OUT_DIR='/mnt/18T/chibao/curate/data/Exercise1'
mkdir -p $OUT_DIR

# Change to out dir 
cd $OUT_DIR

# Download necessary data 
wget 'https://www.ncbi.nlm.nih.gov/geo/download/?acc=GSE83338&format=file&file=GSE83338%5FFPKM%2Etxt%2Egz' -O 'GSE83338_FPKM.txt.gz'

# Unzip the downloaded file (.gz into txt)
gunzip GSE83338_FPKM.txt.gz

# Check the txt file after unzip 
head GSE83338_FPKM.txt | column -t

# Run this script: bash /mnt/18T/chibao/curate/code/Exercise1/01_preprocess.sh