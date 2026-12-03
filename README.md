# Pyruvate Kinase M (PKM) binds ribosomes in a poly-ADP ribosylation dependent manner to induce translational stalling

Code by Brian A. Yee for the PKM2 eCLIP replicate analyses in:

Kejiou NS, Ilan L, Aigner S, Luo E-C, Tonn T, Özadam H, Lee M, Cole GB, Rabano I, Rajakulendran N,
Yee BA, Najafabadi HS, Moraes TF, Angers S, Yeo GW, Cenik C, Palazzo AF. Pyruvate Kinase M (PKM) binds
ribosomes in a poly-ADP ribosylation dependent manner to induce translational stalling.
*Nucleic Acids Research* 51(12):6461-6478 (2023). https://doi.org/10.1093/nar/gkad440

## Data accessions

| Data | Accession / location | Notes |
|---|---|---|
| PKM2 eCLIP (HepG2, 2 IP + 2 size-matched inputs) | GEO GSE229167 | Cited in Methods ("All sequence data was deposited to GEO (GSE229167)"). As of 2026-12-02 the GEO page for GSE229167 reports the series as private, and it is being left private for now. Contact the corresponding authors for access. |
| PKM2 eCLIP browser tracks | UCSC track hub `https://s3-us-west-1.amazonaws.com/sauron-yeo/20170112_PKM2_CLIP/hub.txt` | Data Availability. The Figure 3J legend spells the bucket `sauronyeo`, which does not exist; `sauron-yeo` (Data Availability) is correct. This 2017 hub was built by co-authors, not by the code here. |
| Ribosome profiling / RNA-seq (HEK293T shPKM) | GEO GSE202881 | Co-author data (Cenik lab); not processed here. |
| Proteomics | ProteomeXchange PXD038978, MassIVE MSV000090938 | Co-author data. |

TSCC locations (B. Yee storage): the GEO submission folder
`/tscc/projects/ps-yeolab3/bay001/enching_stefan_pkm_20230126/permanent_data/GEO/` holds links to the six
raw FASTQs (`fastq_checksums.txt`), the eight bigWigs, the two input-normalized peak BEDs, `rep1.vs.rep2.bed`
and the metadata sheet. The raw FASTQs, BAMs, bigWigs and input-normalized peaks were produced in 2017 in a
co-author's folder (see "Co-author analyses"); only `rep1.vs.rep2.bed` comes from code in this repository.
Because GSE229167 is private, the deposited files could not be compared (md5) with these local files.

## Contents

| File | Description | Feeds |
|---|---|---|
| `01_idr/PKM_IDR.yaml` | Input manifest for the eCLIP IDR / merge-peaks CWL pipeline (`eCLIP_full_IDR_pipeline_2inputs_scatter`), run 2023-01-29 on the 2017 replicate BAMs and CLIPper peaks. The pipeline re-normalizes each replicate's peaks against its size-matched input, then runs IDR. | Methods "Irreproducibility discovery rate": "IDR ... was performed, yielding 1907 common peaks between the two replicates (consistency ratio: 5.37; rescue ratio: 2.40)." Supplementary Figure S6A (5,078 and 1,996 significant peaks per replicate, 1,907 reproducible peaks). GEO processed file `rep1.vs.rep2.bed`. |
| `02_peak_counts/get_sigpeak_number.ipynb` | Counts input-normalized peaks with -log10 p >= 5 and log2 fold enrichment >= 3 per replicate and writes them as BEDs. (probable) | Supplementary Table S3: the "Stringent RBP-enriched cluster" counts (3622, 1167) and the peak sets in the two peak sheets (same coordinates). Results: "We identified approximately 4000 enriched crosslinking peaks in comparison to the size-matched inputs (8-fold enrichment, P-value < 10^-5)". The Table S3 sheets carry an annotation column from the co-author's 2017 annotated BEDs, so the table itself was assembled from those files; this notebook gives the same peaks. |
| `03_replicate_gene_overlap/run_annotation.sh` | Annotates each replicate's input-normalized peak BED with Gencode v19 regions and genes (calls E. L. Van Nostrand's `annotate_peaks_bedformat_wproxdistal_lncRNA.pl`, not included). | Inputs of the Venn notebook below. |
| `03_replicate_gene_overlap/gene_level_venns.ipynb` | Genes with at least one significant peak (-log10 p >= 3, log2 fold enrichment >= 3) in each replicate, drawn as a Venn diagram. | Supplementary Figure S6B (750 / 602 / 188 genes). |

What each step read at run time:

- `01_idr`: the two merged IP BAMs, the two size-matched input BAMs and the two CLIPper peak BEDs from the
  2017 processing (`<pkm_collaborate_dir>/processed_data_v1/`).
- `02_peak_counts`: the glob `*.compressed.bed` matched the two 2017 input-normalized peak files
  `PKM2_R{1,2}_01.basedon_PKM2_R{1,2}_01.peaks.l2inputnormnew.bed.compressed.bed`.
- `03_replicate_gene_overlap/run_annotation.sh`: the glob `inputs/*.compressed.bed` matched the same two
  files. This is the version that produced the annotated BEDs on 2023-04-07 (saved as a checkpoint copy). The
  copy left in the analysis folder was edited six minutes later to glob `inputs/*peaks.bed` for an
  exploratory replicate scatter plot that is not in the paper.

## Tools and versions

| Step | Tool | Version | Source |
|---|---|---|---|
| IDR / peak merging | eclipidrmergepeaks CWL workflow | 0.1.1 CWL files (the run's version marker file says 0.1.0) | pipeline run log |
| IDR | idr (container `brianyee/idr`) | 2.0.2 | workflow CWL `DockerRequirement` |
| Workflow runner | Toil / cwltool | Toil 3.15.0a1 | pipeline run log |
| Peak counts | Python, pandas | kernel `python3essential 0.0.5` | notebook metadata |
| Peak annotation | perl | `module load perl/5.10.1` | script |
| Venn | Python, pandas, matplotlib_venn | kernel `python3essential` | notebook metadata |

Upstream (co-author 2017 processing, not in this repository): the BAM `@PG` lines and STAR logs give STAR
2.5.2a for both the RepBase and hg19 mapping. The GEO metadata sheet lists STAR v2.4.0j for the RepBase step;
the 2.5.2a in the outputs is the version that ran.

## Co-author analyses (not included)

| Analysis | Co-author | Code |
|---|---|---|
| 2017 eCLIP processing: demultiplexing, trimming, RepBase/hg19 mapping, PCR-duplicate removal, CLIPper peaks, bigWigs (GEO GSE229167 raw/processed files; Table S3 read statistics) | En-Ching Luo (run with the lab's GATK-Queue eCLIP pipeline) | `en-ching_luo/PKM_collaborate/PMK2_manifest.txt`, `PMK2_piplie.sh`, `PKM2_piplie_v2.sh`, `PKM2_piplie_v3.sh`, `demux_0.sh`, `scripts/PMK2_V1.txt`, `barcodes/` |
| Input normalization of peaks (GEO peak BEDs; Table S3 peaks) | En-Ching Luo | `en-ching_luo/PKM_collaborate/input_norm_v1/*.sh`, `PKM2_inputnorm.txt*` |
| UCSC track hub cited in Fig. 3J and Data Availability | En-Ching Luo | `en-ching_luo/PKM_collaborate/processed_data_v1/trackhub/` |
| Peak overlap with coding exons for amino-acid analyses (Fig. 3K-M, Supplementary Fig. S8) | En-Ching Luo (bedtools steps); downstream analysis by the Palazzo lab | `en-ching_luo/PKM_collaborate/amino_acid/*.txt`; downstream: Not found |
| Region distribution per replicate (Fig. 3C), metagene (Fig. 3D) | Not stated | Not found |
| rRNA / repeat-family mapping (Supplementary Fig. S7) | Not stated | Not found |
| Localization enrichment of eCLIP targets (Fig. 3E), overlaps with ribosome-profiling and PARylated proteins (Figs. 4A-B, 4H-I, 5A) | Palazzo lab | Not found |
| Ribosome profiling and RNA-seq (RiboFlow; GSE202881; Fig. 4, Supplementary Fig. S9, Table S4) | Cenik lab (H. Özadam, M. Lee, C. Cenik) | Out of scope |
| Proteomics, biochemistry, MST, westerns (Figs. 1-2, 3A-B, 3F-I, 5B-F) | Experimental co-authors | Out of scope |

## Notes

- Paths in these files refer to TSCC storage as it was at run time (`/home/bay001/...`, `/projects/ps-yeolab4/...`).
- The 2017 processed data lived in a co-author's folder; in `01_idr/PKM_IDR.yaml` and
  `02_peak_counts/get_sigpeak_number.ipynb` that folder is replaced by `<pkm_collaborate_dir>`. Nothing else was changed.
- Notebook outputs were cleared, `execution_count` reset and cell metadata emptied; code is otherwise unmodified.
- `03_replicate_gene_overlap/run_annotation.sh` needs `annotate_peaks_bedformat_wproxdistal_lncRNA.pl`
  (E. L. Van Nostrand, Yeo lab eCLIP tools) in the working directory.
- Methods state the eCLIP libraries were "sequenced on a HiSeq 4000 instrument (Illumina) in paired-end 55 bp
  mode". The FASTQ read names carry instrument `D00611` and a `...BCXY` flowcell (HiSeq 2500 rapid run), and
  the GEO metadata sheet lists Illumina HiSeq 2500; HiSeq 2500 appears to be correct.
- Not included (no published result): a 2023 re-run of the eCLIP pipeline 0.7.0 and its track hub, region-level
  normalization, replicate log2-fold-enrichment scatter plots, and a pie chart of IDR peak regions.
