#!/bin/bash

module load perl/5.10.1

for BED in $(ls inputs/*.compressed.bed ); do
  echo ${BED};
  perl annotate_peaks_bedformat_wproxdistal_lncRNA.pl ${BED} hg19;
done
