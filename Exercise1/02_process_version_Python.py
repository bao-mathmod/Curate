# I already have my own python environment that contain the necessary packages to do this task such as pandas and os
# Already activate with: mamba activate sc_bao
# To run the script: python /mnt/18T/chibao/curate/code/Exercise1/02_process.py

# Main Script to do the task 
## 1. Load packages
import pandas as pd 
import os 

## 2. Config
source_dir = '/mnt/18T/chibao/curate/data/Exercise1'
input = 'GSE83338_FPKM.txt'
output = 'GSE83338_FPKM_transposed.tsv'

input_path = os.path.join(source_dir, input)
output_path = os.path.join(source_dir, output)

## 3. Create the function to do the task (I prefer to use the functions instead of doing separately)
def transpose_data():
    print(f"Starting to do the task")
    print(f"Load/Read the TXT file from: {input_path}")

    # Ensure the file exists (I can check manually but just in simple case)
    if not os.path.exists(input_path):
        print(f'Error: File {input_path} does not exist. Check manually')
        return
    
    try:
        # Read data 
        df = pd.read_csv(input_path, sep='\t', index_col=0) # Tab separated file and first column is the row label, not actual data
        # Check dimensions of the file (optional but I think it is not necessary)
        print(f'Dimensions: {df.shape} (Rows: Genes, Columns: Samples)') # Uncomment or comment if want to check

        # Transpose (main task)
        df_transposed = df.T # Create a new dataframe with the command .T to swap
        # Check dimensions after transposing (optional - uncomment or comment is ok)
        print(f'Dimensions (after): {df_transposed.shape} (Rows: Samples, Columns: Genes)')

        # Write to TSV format (as the question required)
        df_transposed.to_csv(output_path, sep='\t') # sep = "\t" define as tsv and sep = "," define as csv
        print(f'Done! Check output at {output_path}')
    except Exception as e:
        print(f'An error occurred: {e}')

if __name__ == '__main__':
    transpose_data()
