# Load library
from pysradb import SRAweb

# Connect to SRA
db = SRAweb()

# Query metadata for project PRJNA325632 (can be found this information at GEO website)
df = db.sra_metadata("PRJNA325632", detailed=True)

# Check
print(df.head())

# Save
df.to_csv("PRJNA325632_metadata.tsv", sep="\t", index=False)
