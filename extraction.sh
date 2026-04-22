sudo apt install pigz

tar -I pigz -tf synthea_1m_fhir_3_0_May_24.tar.gz #gives the file structure
nproc #16 for me, so pigz will make a difference

tar -I pigz -xf synthea_1m_fhir_3_0_May_24.tar.gz \
    synthea_1m_fhir_3_0_May_24/output_1_20170524T232103.tar.gz #extracting only one to see the structure

tar -I pigz -tf synthea_1m_fhir_3_0_May_24/output_1_20170524T232103.tar.gz | head -30 #shows the file structure now

tar -I pigz -tf synthea_1m_fhir_3_0_May_24/output_1_20170524T232103.tar.gz | grep "csv/" #since I wanted the CSVs, checking what is present in the folder

# I had 630G of space free on the drive, so unzipping locally is not space-constrained. If it were, one way out was to use Google Cloud's compute.

tar -I pigz -xf synthea_1m_fhir_3_0_May_24.tar.gz --wildcards "*.tar.gz" -C /media/ubunt/DATA/ #extracting all 12 chunks

mkdir csvs/ #here is where all the csvs will go

#after quite a bit of struggling, realised that wildcards do not work that well. 
#so explicitly instruct looking inside only the csv/ folder in each zip file (inner_zip, since the outer zip is already extracted)
for archive in /media/ubunt/DATA/synthea_1m_fhir_3_0_May_24/output_*.tar.gz; do
    batch=$(basename "$archive" .tar.gz | cut -d_ -f1-2)
    mkdir -p /media/ubunt/DATA/csvs/"$batch"
    tar -I pigz -xf "$archive" \
        --strip-components=2 \
        -C /media/ubunt/DATA/csvs/"$batch"/ \
        "${batch}/csv/"
done
