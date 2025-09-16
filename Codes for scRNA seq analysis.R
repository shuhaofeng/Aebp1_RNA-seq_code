### Codes of the manuscript
### Update on 2025/09/14
### Including revised codes
sessionInfo()
#R version 4.3.2 (2023-10-31 ucrt)
#Platform: x86_64-w64-mingw32/x64 (64-bit)
#Running under: Windows 11 x64 (build 22631)
#
#Matrix products: default
#
#
#locale:
#  [1] LC_COLLATE=Chinese (Simplified)_China.utf8  LC_CTYPE=Chinese (Simplified)_China.utf8    LC_MONETARY=Chinese (Simplified)_China.utf8 LC_NUMERIC=C                               
#[5] LC_TIME=Chinese (Simplified)_China.utf8    
#
#time zone: Asia/Shanghai
#tzcode source: internal
#
#attached base packages:
#  [1] stats4    stats     graphics  grDevices utils     datasets  methods   base     
#
#other attached packages:
#  [1] BiocManager_1.30.22         RColorBrewer_1.1-3          lubridate_1.9.3             forcats_1.0.0               stringr_1.5.1               purrr_1.0.2                
#[7] readr_2.1.5                 tidyr_1.3.1                 tibble_3.2.1                tidyverse_2.0.0             viridis_0.6.5               viridisLite_0.4.2          
#[13] paletteer_1.6.0             shiny_1.8.0                 gprofiler2_0.2.3            biomaRt_2.58.2              glmGamPoi_1.14.3            DoubletFinder_2.0.4        
#[19] dittoSeq_1.14.2             ggsci_3.0.0                 SeuratWrappers_0.3.4        plotly_4.10.4               PCAtools_2.14.0             scran_1.30.2               
#[25] Matrix_1.6-5                hdf5r_1.3.9                 sctransform_0.4.1           ggThemeAssist_0.1.5         edgeR_4.0.16                limma_3.58.1               
#[31] DOSE_3.28.2                 EnhancedVolcano_1.20.0      ggrepel_0.9.5               clusterProfiler_4.10.0      pheatmap_1.0.12             DESeq2_1.42.0              
#[37] magrittr_2.0.3              rlang_1.1.3                 scater_1.30.1               ggplot2_3.5.0               scuttle_1.12.0              SingleCellExperiment_1.24.0
#[43] SummarizedExperiment_1.32.0 Biobase_2.62.0              GenomicRanges_1.54.1        GenomeInfoDb_1.38.6         IRanges_2.36.0              S4Vectors_0.40.2           
#[49] BiocGenerics_0.48.1         MatrixGenerics_1.14.0       matrixStats_1.2.0           data.table_1.15.0           patchwork_1.2.0             Seurat_5.0.1               
#[55] dplyr_1.1.4                 SeuratObject_5.0.1          sp_2.1-3                   
#
#loaded via a namespace (and not attached):
#  [1] R.methodsS3_1.8.2         progress_1.2.3            goftest_1.2-3             Biostrings_2.70.2         vctrs_0.6.5               spatstat.random_3.2-2     shape_1.4.6.1            
#[8] digest_0.6.34             png_0.1-8                 deldir_2.0-2              parallelly_1.37.0         MASS_7.3-60               reshape2_1.4.4            foreach_1.5.2            
#[15] httpuv_1.6.14             qvalue_2.34.0             withr_3.0.0               ggrastr_1.0.2             xfun_0.42                 ggfun_0.1.4               ellipsis_0.3.2           
#[22] survival_3.5-7            memoise_2.0.1             ggbeeswarm_0.7.2          gson_0.1.0                systemfonts_1.0.5         GlobalOptions_0.1.2       ragg_1.2.7               
#[29] tidytree_0.4.6            zoo_1.8-12                pbapply_1.7-2             R.oo_1.26.0               prettyunits_1.2.0         rematch2_2.1.2            KEGGREST_1.42.0          
#[36] promises_1.2.1            httr_1.4.7                globals_0.16.2            fitdistrplus_1.1-11       rstudioapi_0.15.0         miniUI_0.1.1.1            generics_0.1.3           
#[43] curl_5.2.0                zlibbioc_1.48.0           ScaledMatrix_1.10.0       ggraph_2.1.0              polyclip_1.10-6           GenomeInfoDbData_1.2.11   SparseArray_1.2.4        
#[50] doParallel_1.0.17         xtable_1.8-4              evaluate_0.23             S4Arrays_1.2.0            BiocFileCache_2.10.1      hms_1.1.3                 irlba_2.3.5.1            
#[57] colorspace_2.1-0          filelock_1.0.3            ROCR_1.0-11               reticulate_1.35.0         spatstat.data_3.0-4       lmtest_0.9-40             later_1.3.2              
#[64] ggtree_3.10.0             lattice_0.21-9            spatstat.geom_3.2-8       future.apply_1.11.1       scattermore_1.2           XML_3.99-0.16.1           shadowtext_0.1.3         
#[71] cowplot_1.1.3             RcppAnnoy_0.0.22          pillar_1.9.0              nlme_3.1-163              iterators_1.0.14          compiler_4.3.2            beachmat_2.18.1          
#[78] RSpectra_0.16-1           stringi_1.8.3             tensor_1.5                plyr_1.8.9                crayon_1.5.2              abind_1.4-5               gridGraphics_0.5-1       
#[85] locfit_1.5-9.8            graphlayouts_1.1.0        bit_4.0.5                 fastmatch_1.1-4           codetools_0.2-19          textshaping_0.3.7         BiocSingular_1.18.0      
#[92] bslib_0.6.1               GetoptLong_1.0.5          mime_0.12                 splines_4.3.2             circlize_0.4.16           Rcpp_1.0.12               fastDummies_1.7.3        
#[99] dbplyr_2.4.0              sparseMatrixStats_1.14.0  prismatic_1.1.1           HDO.db_0.99.1             knitr_1.45                blob_1.2.4                utf8_1.2.4               
#[106] clue_0.3-65               fs_1.6.3                  listenv_0.9.1             DelayedMatrixStats_1.24.0 ggplotify_0.1.2           statmod_1.5.0             tzdb_0.4.0               
#[113] tweenr_2.0.2              pkgconfig_2.0.3           tools_4.3.2               cachem_1.0.8              RSQLite_2.3.5             DBI_1.2.2                 fastmap_1.1.1            
#[120] rmarkdown_2.25            scales_1.3.0              grid_4.3.2                ica_1.0-3                 sass_0.4.8                dotCall64_1.1-1           RANN_2.6.1               
#[127] farver_2.1.1              tidygraph_1.3.1           scatterpie_0.2.1          yaml_2.3.8                cli_3.6.2                 leiden_0.4.3.1            lifecycle_1.0.4          
#[134] uwot_0.1.16               presto_1.0.0              bluster_1.12.0            BiocParallel_1.36.0       rjson_0.2.21              timechange_0.3.0          gtable_0.3.4             
#[141] ggridges_0.5.6            progressr_0.14.0          parallel_4.3.2            ape_5.7-1                 jsonlite_1.8.8            RcppHNSW_0.6.0            bitops_1.0-7             
#[148] bit64_4.0.5               Rtsne_0.17                yulab.utils_0.1.4         spatstat.utils_3.0-4      BiocNeighbors_1.20.2      jquerylib_0.1.4           metapod_1.10.1           
#[155] GOSemSim_2.28.1           dqrng_0.3.2               R.utils_2.12.3            lazyeval_0.2.2            htmltools_0.5.7           enrichplot_1.22.0         GO.db_3.18.0             
#[162] rappdirs_0.3.3            formatR_1.14              glue_1.7.0                spam_2.10-0               XVector_0.42.0            RCurl_1.98-1.14           treeio_1.26.0            
#[169] gridExtra_2.3             igraph_2.0.2              R6_2.5.1                  labeling_0.4.3            cluster_2.1.4             aplot_0.2.2               DelayedArray_0.28.0      
#[176] tidyselect_1.2.0          vipor_0.4.7               ggforce_0.4.2             xml2_1.3.6                AnnotationDbi_1.64.1      future_1.33.1             rsvd_1.0.5               
#[183] munsell_0.5.0             KernSmooth_2.23-22        ComplexHeatmap_2.18.0     htmlwidgets_1.6.4         fgsea_1.28.0    

### load these packages====
library(dplyr)
library(Seurat)
library(patchwork)
library(data.table)
library(scater)
library(ggplot2)
library(rlang)
library(magrittr)
library(DESeq2)
library(pheatmap)
library(clusterProfiler)
library(EnhancedVolcano)
library(DOSE)
library(edgeR)
library(limma)
library(ggThemeAssist)
library(sctransform)
library(hdf5r)
library(Matrix)
library(scran)
library(PCAtools)
library(plotly)
library(SeuratWrappers)
library(ggsci)
library(dittoSeq)
library(DoubletFinder)
library(Matrix)
library(glmGamPoi)
library(biomaRt)
library(gprofiler2)
library(GSVA)

### scRNA seq data preparation====
# Read matrix (filtered)
setwd("D:/JCI_Insight/scRNA_seq_analysis")
WT_01.data <- Read10X(data.dir = "matrix/AM3N754_WT1/outs/filtered_feature_bc_matrix/")
WT_02.data <- Read10X(data.dir = "matrix/AM3N756_WT2/outs/filtered_feature_bc_matrix/")
WT_03.data <- Read10X(data.dir = "matrix/AM3N874_WT3/outs/filtered_feature_bc_matrix/")
WT_04.data <- Read10X(data.dir = "matrix/AM3G101_WT4/outs/filtered_feature_bc_matrix/")
KO_01.data <- Read10X(data.dir = "matrix/AM3N755_KO1/outs/filtered_feature_bc_matrix/")
KO_02.data <- Read10X(data.dir = "matrix/AM3N757_KO2/outs/filtered_feature_bc_matrix/")
KO_03.data <- Read10X(data.dir = "matrix/AM3N875_KO3/outs/filtered_feature_bc_matrix/")
KO_04.data <- Read10X(data.dir = "matrix/AM3G103_KO4/outs/filtered_feature_bc_matrix/")
# Create Seurat objects
WT_01 <- CreateSeuratObject(counts = WT_01.data, project = "WT_Sample_01", min.cells = 1, min.features = 200)
WT_02 <- CreateSeuratObject(counts = WT_02.data, project = "WT_Sample_02", min.cells = 1, min.features = 200)
WT_03 <- CreateSeuratObject(counts = WT_03.data, project = "WT_Sample_03", min.cells = 1, min.features = 200)
WT_04 <- CreateSeuratObject(counts = WT_04.data, project = "WT_Sample_04", min.cells = 1, min.features = 200)
KO_01 <- CreateSeuratObject(counts = KO_01.data, project = "KO_Sample_01", min.cells = 1, min.features = 200)
KO_02 <- CreateSeuratObject(counts = KO_02.data, project = "KO_Sample_02", min.cells = 1, min.features = 200)
KO_03 <- CreateSeuratObject(counts = KO_03.data, project = "KO_Sample_03", min.cells = 1, min.features = 200)
KO_04 <- CreateSeuratObject(counts = KO_04.data, project = "KO_Sample_04", min.cells = 1, min.features = 200)
# Mitochondrial RNA percentage calculation
WT_01 <- PercentageFeatureSet(WT_01, "^mt-", col.name = "percent_mito")
WT_02 <- PercentageFeatureSet(WT_02, "^mt-", col.name = "percent_mito")
WT_03 <- PercentageFeatureSet(WT_03, "^mt-", col.name = "percent_mito")
WT_04 <- PercentageFeatureSet(WT_04, "^mt-", col.name = "percent_mito")
KO_01 <- PercentageFeatureSet(KO_01, "^mt-", col.name = "percent_mito")
KO_02 <- PercentageFeatureSet(KO_02, "^mt-", col.name = "percent_mito")
KO_03 <- PercentageFeatureSet(KO_03, "^mt-", col.name = "percent_mito")
KO_04 <- PercentageFeatureSet(KO_04, "^mt-", col.name = "percent_mito")
# Normalize data
WT_01 = NormalizeData(WT_01)
WT_02 = NormalizeData(WT_02)
WT_03 = NormalizeData(WT_03)
WT_04 = NormalizeData(WT_04)
KO_01 = NormalizeData(KO_01)
KO_02 = NormalizeData(KO_02)
KO_03 = NormalizeData(KO_03)
KO_04 = NormalizeData(KO_04)
# Cell cycle stage calculation
s.genes <- cc.genes$s.genes
g2m.genes <- cc.genes$g2m.genes
m.s.genes = gorth(cc.genes$s.genes, source_organism = "hsapiens", target_organism = "mmusculus")$ortholog_name
m.g2m.genes= gorth(cc.genes$g2m.genes, source_organism = "hsapiens", target_organism = "mmusculus")$ortholog_name
WT_01 <- CellCycleScoring(WT_01, s.features = m.s.genes, g2m.features = m.g2m.genes, set.ident = TRUE)
WT_02 <- CellCycleScoring(WT_02, s.features = m.s.genes, g2m.features = m.g2m.genes, set.ident = TRUE)
WT_03 <- CellCycleScoring(WT_03, s.features = m.s.genes, g2m.features = m.g2m.genes, set.ident = TRUE)
WT_04 <- CellCycleScoring(WT_04, s.features = m.s.genes, g2m.features = m.g2m.genes, set.ident = TRUE)
KO_01 <- CellCycleScoring(KO_01, s.features = m.s.genes, g2m.features = m.g2m.genes, set.ident = TRUE)
KO_02 <- CellCycleScoring(KO_02, s.features = m.s.genes, g2m.features = m.g2m.genes, set.ident = TRUE)
KO_03 <- CellCycleScoring(KO_03, s.features = m.s.genes, g2m.features = m.g2m.genes, set.ident = TRUE)
KO_04 <- CellCycleScoring(KO_04, s.features = m.s.genes, g2m.features = m.g2m.genes, set.ident = TRUE)
WT_01$CC.Difference <- WT_01$S.Score - WT_01$G2M.Score
WT_02$CC.Difference <- WT_02$S.Score - WT_02$G2M.Score
WT_03$CC.Difference <- WT_03$S.Score - WT_03$G2M.Score
WT_04$CC.Difference <- WT_04$S.Score - WT_04$G2M.Score
KO_01$CC.Difference <- KO_01$S.Score - KO_01$G2M.Score
KO_02$CC.Difference <- KO_02$S.Score - KO_02$G2M.Score
KO_03$CC.Difference <- KO_03$S.Score - KO_03$G2M.Score
KO_04$CC.Difference <- KO_04$S.Score - KO_04$G2M.Score

### SCTransform, Dimentions reduction, Clustering (Unsuperized)====
# SCTransform
WT_01 <- SCTransform(WT_01, method = "glmGamPoi", vars.to.regress = c("percent_mito",'nFeature_RNA', 'nCount_RNA'), verbose = T)
WT_02 <- SCTransform(WT_02, method = "glmGamPoi", vars.to.regress = c("percent_mito",'nFeature_RNA', 'nCount_RNA'), verbose = T)
WT_03 <- SCTransform(WT_03, method = "glmGamPoi", vars.to.regress = c("percent_mito",'nFeature_RNA', 'nCount_RNA'), verbose = T)
WT_04 <- SCTransform(WT_04, method = "glmGamPoi", vars.to.regress = c("percent_mito",'nFeature_RNA', 'nCount_RNA'), verbose = T)
KO_01 <- SCTransform(KO_01, method = "glmGamPoi", vars.to.regress = c("percent_mito",'nFeature_RNA', 'nCount_RNA'), verbose = T)
KO_02 <- SCTransform(KO_02, method = "glmGamPoi", vars.to.regress = c("percent_mito",'nFeature_RNA', 'nCount_RNA'), verbose = T)
KO_03 <- SCTransform(KO_03, method = "glmGamPoi", vars.to.regress = c("percent_mito",'nFeature_RNA', 'nCount_RNA'), verbose = T)
KO_04 <- SCTransform(KO_04, method = "glmGamPoi", vars.to.regress = c("percent_mito",'nFeature_RNA', 'nCount_RNA'), verbose = T)
# Dimentions reduction via PCA method
WT_01 = RunPCA(WT_01, verbose = T, npcs = 50)
WT_02 = RunPCA(WT_02, verbose = T, npcs = 50)
WT_03 = RunPCA(WT_03, verbose = T, npcs = 50)
WT_04 = RunPCA(WT_04, verbose = T, npcs = 50)
KO_01 = RunPCA(KO_01, verbose = T, npcs = 50)
KO_02 = RunPCA(KO_02, verbose = T, npcs = 50)
KO_03 = RunPCA(KO_03, verbose = T, npcs = 50)
KO_04 = RunPCA(KO_04, verbose = T, npcs = 50)
# Clustering
set.seed(101)
WT_01 <- FindNeighbors(WT_01,dims = 1:50,k.param =round(sqrt(ncol(WT_01))))
WT_02 <- FindNeighbors(WT_02,dims = 1:50,k.param =round(sqrt(ncol(WT_02))))
WT_03 <- FindNeighbors(WT_03,dims = 1:50,k.param =round(sqrt(ncol(WT_03))))
WT_04 <- FindNeighbors(WT_04,dims = 1:50,k.param =round(sqrt(ncol(WT_04))))
KO_01 <- FindNeighbors(KO_01,dims = 1:50,k.param =round(sqrt(ncol(KO_01))))
KO_02 <- FindNeighbors(KO_02,dims = 1:50,k.param =round(sqrt(ncol(KO_02))))
KO_03 <- FindNeighbors(KO_03,dims = 1:50,k.param =round(sqrt(ncol(KO_03))))
KO_04 <- FindNeighbors(KO_04,dims = 1:50,k.param =round(sqrt(ncol(KO_04))))
WT_01 <- FindClusters(WT_01,resolution = 1)
WT_02 <- FindClusters(WT_02,resolution = 1)
WT_03 <- FindClusters(WT_03,resolution = 1)
WT_04 <- FindClusters(WT_04,resolution = 1)
KO_01 <- FindClusters(KO_01,resolution = 1)
KO_02 <- FindClusters(KO_02,resolution = 1)
KO_03 <- FindClusters(KO_03,resolution = 1)
KO_04 <- FindClusters(KO_04,resolution = 1)
# Dimentions reduction via UMAP method
WT_01 = RunUMAP(WT_01, dims = 1:50, verbose = T,n.neighbors =round(sqrt(ncol(WT_01))))
WT_02 = RunUMAP(WT_02, dims = 1:50, verbose = T,n.neighbors =round(sqrt(ncol(WT_02))))
WT_03 = RunUMAP(WT_03, dims = 1:50, verbose = T,n.neighbors =round(sqrt(ncol(WT_03))))
WT_04 = RunUMAP(WT_04, dims = 1:50, verbose = T,n.neighbors =round(sqrt(ncol(WT_04))))
KO_01 = RunUMAP(KO_01, dims = 1:50, verbose = T,n.neighbors =round(sqrt(ncol(KO_01))))
KO_02 = RunUMAP(KO_02, dims = 1:50, verbose = T,n.neighbors =round(sqrt(ncol(KO_02))))
KO_03 = RunUMAP(KO_03, dims = 1:50, verbose = T,n.neighbors =round(sqrt(ncol(KO_03))))
KO_04 = RunUMAP(KO_04, dims = 1:50, verbose = T,n.neighbors =round(sqrt(ncol(KO_04))))
# Visualize UMAP plots
DimPlot(WT_01,reduction="umap",label=T)
DimPlot(WT_02,reduction="umap",label=T)
DimPlot(WT_03,reduction="umap",label=T)
DimPlot(WT_04,reduction="umap",label=T)
DimPlot(KO_01,reduction="umap",label=T)
DimPlot(KO_02,reduction="umap",label=T)
DimPlot(KO_03,reduction="umap",label=T)
DimPlot(KO_04,reduction="umap",label=T)
# Visualize cononical osteoblast markers expressions
select_markers <- c("Alpl","Col1a1","Sp7","Spp1","Runx2","Bglap","Ibsp")
DotPlot(WT_01,features = select_markers)
DotPlot(WT_02,features = select_markers)
DotPlot(WT_03,features = select_markers)
DotPlot(WT_04,features = select_markers)
DotPlot(KO_01,features = select_markers)
DotPlot(KO_02,features = select_markers)
DotPlot(KO_03,features = select_markers)
DotPlot(KO_04,features = select_markers)
# Mark the subpopulations highly express osteoblast markers
DimPlot(WT_01,cols =used_colors,pt.size = 1 ,alpha = 1,label = F,cells.highlight=WhichCells(WT_01, idents = 13))
DimPlot(WT_02,cols =used_colors,pt.size = 1 ,alpha = 1,label = F,cells.highlight=WhichCells(WT_02, idents = 4))
DimPlot(WT_03,cols =used_colors,pt.size = 1 ,alpha = 1,label = F,cells.highlight=WhichCells(WT_03, idents = 9))
DimPlot(WT_04,cols =used_colors,pt.size = 1 ,alpha = 1,label = F,cells.highlight=WhichCells(WT_04, idents = 12))
DimPlot(KO_01,cols =used_colors,pt.size = 1 ,alpha = 1,label = F,cells.highlight=WhichCells(KO_01, idents = 7))
DimPlot(KO_02,cols =used_colors,pt.size = 1 ,alpha = 1,label = F,cells.highlight=WhichCells(KO_02, idents = 5))
DimPlot(KO_03,cols =used_colors,pt.size = 1 ,alpha = 1,label = F,cells.highlight=WhichCells(KO_03, idents = 13))
DimPlot(KO_04,cols =used_colors,pt.size = 1 ,alpha = 1,label = F,cells.highlight=WhichCells(KO_04, idents = 4))

### Integration====
# Set necessary identities for the cells
WT_01[["Conditions"]] <- "WT"
WT_02[["Conditions"]] <- "WT"
WT_03[["Conditions"]] <- "WT"
WT_04[["Conditions"]] <- "WT"
KO_01[["Conditions"]] <- "KO"
KO_02[["Conditions"]] <- "KO"
KO_03[["Conditions"]] <- "KO"
KO_04[["Conditions"]] <- "KO"
WT_01[["Samples"]] <- "WT_Sample_01"
WT_02[["Samples"]] <- "WT_Sample_02"
WT_03[["Samples"]] <- "WT_Sample_03"
WT_04[["Samples"]] <- "WT_Sample_04"
KO_01[["Samples"]] <- "KO_Sample_01"
KO_02[["Samples"]] <- "KO_Sample_02"
KO_03[["Samples"]] <- "KO_Sample_03"
KO_04[["Samples"]] <- "KO_Sample_04"
# Integration to check cell quality
DefaultAssay(WT_01) <- "RNA"
DefaultAssay(WT_02) <- "RNA"
DefaultAssay(WT_03) <- "RNA"
DefaultAssay(WT_04) <- "RNA"
DefaultAssay(KO_01) <- "RNA"
DefaultAssay(KO_02) <- "RNA"
DefaultAssay(KO_03) <- "RNA"
DefaultAssay(KO_04) <- "RNA"
WT_01 <- SCTransform(WT_01, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
WT_02 <- SCTransform(WT_02, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
WT_03 <- SCTransform(WT_03, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
WT_04 <- SCTransform(WT_04, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
KO_01 <- SCTransform(KO_01, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
KO_02 <- SCTransform(KO_02, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
KO_03 <- SCTransform(KO_03, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
KO_04 <- SCTransform(KO_04, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
combine.list <- list(WT_01=WT_01,
                     WT_02=WT_02,
                     WT_03=WT_03,
                     WT_04=WT_04,
                     KO_01=KO_01,
                     KO_02=KO_02,
                     KO_03=KO_03,
                     KO_04=KO_04)
features <- SelectIntegrationFeatures(object.list = combine.list, nfeatures = 3000)
combine.list <- PrepSCTIntegration(object.list = combine.list, anchor.features = features)
combine.anchors <- FindIntegrationAnchors(object.list = combine.list, normalization.method = "SCT",anchor.features = features)
FSH_H2_4_pair_Integrate <- IntegrateData(anchorset = combine.anchors, normalization.method = "SCT")

# Visualize the cell quality
VlnPlot(FSH_H2_4_pair_Integrate,features = c("percent_mito",'nFeature_RNA', 'nCount_RNA'),ncol = 1,pt.size = 0)

# Subset osteoblastic subpopulations for integration====
WT_01_OB <- subset(WT_01,idents=13,invert=F)
WT_02_OB <- subset(WT_02,idents=4,invert=F)
WT_03_OB <- subset(WT_03,idents=9,invert=F)
WT_04_OB <- subset(WT_04,idents=12,invert=F)
KO_01_OB <- subset(KO_01,idents=7,invert=F)
KO_02_OB <- subset(KO_02,idents=5,invert=F)
KO_03_OB <- subset(KO_03,idents=13,invert=F)
KO_04_OB <- subset(KO_04,idents=4,invert=F)

DefaultAssay(WT_01_OB) <- "RNA"
DefaultAssay(WT_02_OB) <- "RNA"
DefaultAssay(WT_03_OB) <- "RNA"
DefaultAssay(WT_04_OB) <- "RNA"
DefaultAssay(KO_01_OB) <- "RNA"
DefaultAssay(KO_02_OB) <- "RNA"
DefaultAssay(KO_03_OB) <- "RNA"
DefaultAssay(KO_04_OB) <- "RNA"

WT_01_OB <- SCTransform(WT_01_OB, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
WT_02_OB <- SCTransform(WT_02_OB, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
WT_03_OB <- SCTransform(WT_03_OB, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
WT_04_OB <- SCTransform(WT_04_OB, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
KO_01_OB <- SCTransform(KO_01_OB, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
KO_02_OB <- SCTransform(KO_02_OB, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
KO_03_OB <- SCTransform(KO_03_OB, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
KO_04_OB <- SCTransform(KO_04_OB, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)

combine.list <- list(WT_01_OB=WT_01_OB,
                     WT_02_OB=WT_02_OB,
                     WT_03_OB=WT_03_OB,
                     WT_04_OB=WT_04_OB,
                     KO_01_OB=KO_01_OB,
                     KO_02_OB=KO_02_OB,
                     KO_03_OB=KO_03_OB,
                     KO_04_OB=KO_04_OB)

features <- SelectIntegrationFeatures(object.list = combine.list, nfeatures = 3000)
combine.list <- PrepSCTIntegration(object.list = combine.list, anchor.features = features)
combine.anchors <- FindIntegrationAnchors(object.list = combine.list, normalization.method = "SCT",anchor.features = features)
FSH_H2_4_pair_OB_Integrate <- IntegrateData(anchorset = combine.anchors, normalization.method = "SCT")

### Dimentions reduction and Clustering (Unsuperized) for integrated osteoblastic cells====
FSH_H2_4_pair_OB_Integrate <-  RunPCA(FSH_H2_4_pair_OB_Integrate, verbose = T, npcs = 50)
FSH_H2_4_pair_OB_Integrate <- FindNeighbors(FSH_H2_4_pair_OB_Integrate,dims = 1:50,k.param =75)
FSH_H2_4_pair_OB_Integrate <- FindClusters(FSH_H2_4_pair_OB_Integrate,resolution = 0.1)
FSH_H2_4_pair_OB_Integrate = RunUMAP(FSH_H2_4_pair_OB_Integrate, dims = 1:50, verbose = T,n.neighbors =75)

# Visualize UMAP plots
DimPlot(FSH_H2_4_pair_OB_Integrate,label = T,pt.size = 1.5)

### Calculate osteoblastic differentiation scores====
Ob_differentiation_genes <- read.table("Osteoblast differentiation genes mouse.txt")
FSH_H2_4_pair_OB_Integrate <- AddModuleScore(FSH_H2_4_pair_OB_Integrate,features = Ob_differentiation_genes$V1,name=" Ob_enriched",seed = 101,search=T)
FeaturePlot(FSH_H2_4_pair_OB_Integrate,features = " Ob_enriched1",pt.size = 2,order = T)+ scale_colour_gradientn(colours = rev(brewer.pal(n = 11, name = "RdBu")))

# Combine C1，C2，C4 as one identified osteoblast population for lateral analysis
new.cluster.ids <- c("S0","S1","S1","S2","S1","S3","S4")
names(new.cluster.ids) <- levels(FSH_H2_4_pair_OB_Integrate)
FSH_H2_4_pair_OB_Integrate <- RenameIdents(FSH_H2_4_pair_OB_Integrate,new.cluster.ids)
FSH_H2_4_pair_OB_Integrate[["Fusion_clusters"]] <- FSH_H2_4_pair_OB_Integrate@active.ident

# Step 9, Markers analyusis====
DefaultAssay(FSH_H2_4_pair_OB_Integrate) <- "RNA"
FSH_H2_4_pair_OB_Integrate_Fusion_Ob_markers <- FindAllMarkers(FSH_H2_4_pair_OB_Integrate,logfc.threshold = 0.1,min.pct = 0.1,only.pos = T)
write.csv(FSH_H2_4_pair_OB_Integrate_Fusion_Ob_markers,"FSH_H2_4_pair_OB_Integrate_Fusion_Ob_markers.csv")
FeaturePlot(FSH_H2_4_pair_OB_Integrate,features = "Aebp1",order = T,min.cutoff = 'q2',max.cutoff = 'q98',pt.size = 1)
# Take top100 genes for heatmap
FSH_H2_4_pair_OB_Integrate_Fusion_Ob_markers %>% group_by(cluster) %>% top_n(n = 100, wt = avg_log2FC) -> top100
DefaultAssay(FSH_H2_4_pair_OB_Integrate) <- 'integrated'
DoHeatmap(FSH_H2_4_pair_OB_Integrate, features = top100$gene,raster = F) 

# Take top100 genes for GO analysis，tool is on https://biit.cs.ut.ee/gprofiler/gost

# Step 10, Compare the osteoblast difference between WT and KO====
# Subset the osteoblast populations
FSH_H2_4_pair_OB_Integrate_S1_subset <- subset(FSH_H2_4_pair_OB_Integrate,idents="S1",invert=F)
# Random select equal number cells
FSH_H2_4_pair_OB_Integrate_S1_subset_WT_892 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1_subset$Conditions == "WT" ), 892)
FSH_H2_4_pair_OB_Integrate_S1_subset_KO_892 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1_subset$Conditions == "KO" ), 892)
select_cells <- c(FSH_H2_4_pair_OB_Integrate_S1_subset_WT_892,FSH_H2_4_pair_OB_Integrate_S1_subset_KO_892)
DimPlot(FSH_H2_4_pair_OB_Integrate_S1_subset,pt.size = 2,split.by = "Conditions",cells = select_cells)
# Visualize the Aebp1 expression
Idents(FSH_H2_4_pair_OB_Integrate_S1_subset) <- "Conditions"
VlnPlot(FSH_H2_4_pair_OB_Integrate_S1_subset,features ="Aebp1" ,group.by = "Conditions" )
dittoBoxPlot(FSH_H2_4_pair_OB_Integrate_S1_subset,"Aebp1",group.by = "Conditions" ,jitter.size = 0,plots = c( "boxplot"))
dataout <- dittoBoxPlot(FSH_H2_4_pair_OB_Integrate_S1_subset,"Aebp1",group.by = "Conditions" ,jitter.size = 0,plots = c( "boxplot"),data.out=T)
Aebp1expression <- dataout$data
Aebp1expression_data <- data.frame(Aebp1expression)
write.csv(Aebp1expression_data,"Aebp1expression_data.csv")
# Gene expression difference between WT and KO
FSH_H2_4_pair_OB_Integrate_S1_subset_WT_KO_markers <- FindAllMarkers(FSH_H2_4_pair_OB_Integrate_S1_subset,logfc.threshold = 0.1,min.pct = 0.1,only.pos = T,max.cells.per.ident=892)
write.csv(FSH_H2_4_pair_OB_Integrate_S1_subset_WT_KO_markers,"FSH_H2_4_pair_OB_Integrate_S1_subset_WT_KO_markers.csv")
# Take top100 genes for GO analysis，tool is on https://biit.cs.ut.ee/gprofiler/gost
# Select top 100 upregulated genes in WT
S1_WT_UP_genes <- read.table("S1 WT UP.txt")
# Visualize the top 100 genes expressions on sample levels
Idents(FSH_H2_4_pair_OB_Integrate_S1_subset) <- "Samples"
FSH_H2_4_pair_OB_Integrate_S1_subset_Average <- AverageExpression(FSH_H2_4_pair_OB_Integrate_S1_subset,assays = "RNA",return.seurat = T)
FSH_H2_4_pair_OB_Integrate_S1_subset_Average  <- ScaleData(FSH_H2_4_pair_OB_Integrate_S1_subset_Average )
FSH_H2_4_pair_OB_Integrate_S1_subset_Average_Mat <- as.matrix(FSH_H2_4_pair_OB_Integrate_S1_subset_Average@assays[["RNA"]]@layers$scale.data)
rownames(FSH_H2_4_pair_OB_Integrate_S1_subset_Average_Mat) <- rownames(FSH_H2_4_pair_OB_Integrate_S1_subset_Average)
colnames(FSH_H2_4_pair_OB_Integrate_S1_subset_Average_Mat) <- colnames(FSH_H2_4_pair_OB_Integrate_S1_subset_Average)
FSH_H2_4_pair_OB_Integrate_S1_subset_Average_Mat_select <- FSH_H2_4_pair_OB_Integrate_S1_subset_Average_Mat[which(rownames(FSH_H2_4_pair_OB_Integrate_S1_subset_Average_Mat) %in% S1_WT_UP_genes$V1),]
FSH_H2_4_pair_OB_Integrate_S1_subset_Average_Mat_select_Scaled <- t(scale(t(FSH_H2_4_pair_OB_Integrate_S1_subset_Average_Mat_select ), center = T, scale=T))
heatmapcolors <- colorRampPalette(paletteer_d("dichromat::DarkRedtoBlue_18"))(61)
ComplexHeatmap::Heatmap(FSH_H2_4_pair_OB_Integrate_S1_subset_Average_Mat_select_Scaled, cluster_rows = F,name="Ob_differentiation_genes",col = heatmapcolors)


## Revised code for JCI Insight manuscript
## Difference of Osteoblast between WT and cKO
Idents(FSH_H2_4_pair_OB_Integrate_S1_subset) <- "Conditions"
levels(FSH_H2_4_pair_OB_Integrate_S1_subset)
dittoBoxPlot(FSH_H2_4_pair_OB_Integrate_S1_subset,"Aebp1",group.by = "Conditions" ,jitter.size = 0,plots = c( "boxplot"))
table(FSH_H2_4_pair_OB_Integrate_S1_subset$Conditions)
FSH_H2_4_pair_OB_Integrate_S1_subset_WT_892 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1_subset$Conditions == "WT" ), 892)
FSH_H2_4_pair_OB_Integrate_S1_subset_KO_892 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1_subset$Conditions == "KO" ), 892)
select_cells <- c(FSH_H2_4_pair_OB_Integrate_S1_subset_WT_892,FSH_H2_4_pair_OB_Integrate_S1_subset_KO_892)
DimPlot(FSH_H2_4_pair_OB_Integrate_S1_subset,pt.size = 2,split.by = "Conditions",cells = select_cells)
FeaturePlot(FSH_H2_4_pair_OB_Integrate_S1_subset,features = c("Aebp1","Sp7"),blend = T,split.by = "Conditions",cells = select_cells,order = T)
FeaturePlot(FSH_H2_4_pair_OB_Integrate_S1_subset,features = c("Sp7"),split.by = "Conditions",cells = select_cells,order = T,min.cutoff = "q5")
DotPlot(FSH_H2_4_pair_OB_Integrate_S1_subset,features = select_markers)
DotPlot(FSH_H2_4_pair_OB_Integrate_S1_subset,features = select_markers,split.by =  "Samples",cols = c("blue","blue","blue","blue","red","red","red","red"))
DotPlot(FSH_H2_4_pair_OB_Integrate_S1_subset,features = "Aebp1",split.by =  "Samples",cols = c("blue","blue","blue","blue","red","red","red","red"))
FeaturePlot(FSH_H2_4_pair_OB_Integrate_S1_subset,features = "Aebp1",split.by =  "Conditions",order = T,pt.size = 2)
table(FSH_H2_4_pair_OB_Integrate_S1_subset$Conditions)
FSH_H2_4_pair_OB_Integrate_S1_subset_WT_KO_markers <- FindAllMarkers(FSH_H2_4_pair_OB_Integrate_S1_subset,logfc.threshold = 0.1,min.pct = 0.1,only.pos = T,max.cells.per.ident=892)
write.csv(FSH_H2_4_pair_OB_Integrate_S1_subset_WT_KO_markers,"FSH_H2_4_pair_OB_Integrate_S1_subset_WT_KO_markers.csv")
# for GO analysis，tool is on https://biit.cs.ut.ee/gprofiler/gost


## Pseudotime trajectory analysis，monocle v2.22.0====
library(monocle)
library(DDRTree)
set.seed(101)
levels(FSH_H2_4_pair_OB_Integrate)
Idents(FSH_H2_4_pair_OB_Integrate) <- "Fusion_clusters"
levels(FSH_H2_4_pair_OB_Integrate)
FSH_H2_4_pair_OB_Integrate_S1 <- subset(FSH_H2_4_pair_OB_Integrate,idents="S1",invert=F)
Idents(FSH_H2_4_pair_OB_Integrate_S1) <- "Conditions"
levels(FSH_H2_4_pair_OB_Integrate_S1)
DimPlot(FSH_H2_4_pair_OB_Integrate_S1)
table(FSH_H2_4_pair_OB_Integrate_S1$Conditions)
FSH_H2_4_pair_OB_KO1 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1$Samples=="KO_Sample_01"),97)
FSH_H2_4_pair_OB_KO2 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1$Samples=="KO_Sample_02"),97)
FSH_H2_4_pair_OB_KO3 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1$Samples=="KO_Sample_03"),97)
FSH_H2_4_pair_OB_KO4 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1$Samples=="KO_Sample_04"),97)
FSH_H2_4_pair_OB_WT1 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1$Samples=="WT_Sample_01"),97)
FSH_H2_4_pair_OB_WT2 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1$Samples=="WT_Sample_02"),97)
FSH_H2_4_pair_OB_WT3 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1$Samples=="WT_Sample_03"),97)
FSH_H2_4_pair_OB_WT4 <- sample(which(FSH_H2_4_pair_OB_Integrate_S1$Samples=="WT_Sample_04"),97)
FSH_H2_4_pair_OB_Integrate_S1 <- subset(FSH_H2_4_pair_OB_Integrate_S1,cells=c(FSH_H2_4_pair_OB_KO1,
                                                                              FSH_H2_4_pair_OB_KO2,
                                                                              FSH_H2_4_pair_OB_KO3,
                                                                              FSH_H2_4_pair_OB_KO4,
                                                                              FSH_H2_4_pair_OB_WT1,
                                                                              FSH_H2_4_pair_OB_WT2,
                                                                              FSH_H2_4_pair_OB_WT3,
                                                                              FSH_H2_4_pair_OB_WT4))
FSH_H2_4_pair_OB_Integrate_S1_matrix<-as(as.matrix(FSH_H2_4_pair_OB_Integrate_S1@assays$RNA@counts), 'sparseMatrix')
FSH_H2_4_pair_OB_Integrate_S1_feature_ann<-data.frame(gene_id=rownames(FSH_H2_4_pair_OB_Integrate_S1_matrix),gene_short_name=rownames(FSH_H2_4_pair_OB_Integrate_S1_matrix))
rownames(FSH_H2_4_pair_OB_Integrate_S1_feature_ann)<-rownames(FSH_H2_4_pair_OB_Integrate_S1_matrix)
FSH_H2_4_pair_OB_Integrate_S1_fd<-new("AnnotatedDataFrame", data = FSH_H2_4_pair_OB_Integrate_S1_feature_ann)
FSH_H2_4_pair_OB_Integrate_S1_ann<-FSH_H2_4_pair_OB_Integrate_S1@meta.data
FSH_H2_4_pair_OB_Integrate_S1_pd<-new("AnnotatedDataFrame", data =FSH_H2_4_pair_OB_Integrate_S1_ann)
FSH_H2_4_pair_OB_Integrate_S1_cds<-newCellDataSet(FSH_H2_4_pair_OB_Integrate_S1_matrix,phenoData = FSH_H2_4_pair_OB_Integrate_S1_pd,featureData = FSH_H2_4_pair_OB_Integrate_S1_fd,expressionFamily=negbinomial.size())
FSH_H2_4_pair_OB_Integrate_S1_cds<-newCellDataSet(FSH_H2_4_pair_OB_Integrate_S1_matrix,phenoData = FSH_H2_4_pair_OB_Integrate_S1_pd,featureData = FSH_H2_4_pair_OB_Integrate_S1_fd,expressionFamily=negbinomial.size())
head(pData(FSH_H2_4_pair_OB_Integrate_S1_cds))
head(fData(FSH_H2_4_pair_OB_Integrate_S1_cds))
FSH_H2_4_pair_OB_Integrate_S1_cds <- estimateSizeFactors(FSH_H2_4_pair_OB_Integrate_S1_cds)
FSH_H2_4_pair_OB_Integrate_S1_cds <- estimateDispersions(FSH_H2_4_pair_OB_Integrate_S1_cds)
FSH_H2_4_pair_OB_Integrate_S1_res <- differentialGeneTest(FSH_H2_4_pair_OB_Integrate_S1_cds, fullModelFormulaStr = "~Conditions",reducedModelFormulaStr = "~nCount_RNA+nFeature_RNA+percent_mito",relative_expr = TRUE)
FSH_H2_4_pair_OB_Integrate_S1_ordering_genes <- row.names (subset(FSH_H2_4_pair_OB_Integrate_S1_res, qval < 0.05))
FSH_H2_4_pair_OB_Integrate_S1_cds  <- setOrderingFilter(FSH_H2_4_pair_OB_Integrate_S1_cds , FSH_H2_4_pair_OB_Integrate_S1_ordering_genes)
FSH_H2_4_pair_OB_Integrate_S1_cds <- reduceDimension(FSH_H2_4_pair_OB_Integrate_S1_cds,max_components = 2,reduction_method = 'DDRTree',residualModelFormulaStr="~nCount_RNA+nFeature_RNA+percent_mito")
FSH_H2_4_pair_OB_Integrate_S1_cds <- orderCells(FSH_H2_4_pair_OB_Integrate_S1_cds,root_state=7)
plot_cell_trajectory(FSH_H2_4_pair_OB_Integrate_S1_cds,color_by = 'Pseudotime',cell_size = 3)
plot_cell_trajectory(FSH_H2_4_pair_OB_Integrate_S1_cds,color_by = 'State',cell_size = 3)
plot_cell_trajectory(FSH_H2_4_pair_OB_Integrate_S1_cds,color_by = 'Conditions',cell_size = 3)
plot_genes_jitter(FSH_H2_4_pair_OB_Integrate_S1_cds[row.names(subset(fData(FSH_H2_4_pair_OB_Integrate_S1_cds),gene_short_name %in% c('Sox9','Col1a1','Bglap'))),],
                  grouping = "State",color_by = "State",nrow= 1,ncol = NULL,plot_trend = TRUE,cell_size = 1.5)
plot_complex_cell_trajectory(FSH_H2_4_pair_OB_Integrate_S1_cds, color_by = 'Conditions', show_branch_points = T,cell_size = 2, cell_link_size = 0.3)
saveRDS(FSH_H2_4_pair_OB_Integrate_S1_cds,"FSH_H2_4_pair_OB_Integrate_S1_cds.rds")
FSH_H2_4_pair_OB_Integrate_S1_cds_state <- FSH_H2_4_pair_OB_Integrate_S1_cds@phenoData@data$State
FSH_H2_4_pair_OB_Integrate_S1 <- AddMetaData(object = FSH_H2_4_pair_OB_Integrate_S1,metadata = FSH_H2_4_pair_OB_Integrate_S1_cds_state ,col.name = "State")
table(FSH_H2_4_pair_OB_Integrate_S1$Samples,FSH_H2_4_pair_OB_Integrate_S1$State)
mat <- matrix(c(
  30,  3, 12,  3,  0, 25, 24,
  13,  9, 10,  2,  9, 25, 29,
  15,  2, 27,  5, 17, 31,  0,
  0,  1, 10, 14, 30, 39,  3,
  26,  0, 11,  9, 16, 25, 10,
  5,  2, 10,  2, 12, 36, 30,
  8,  2, 24,  6,  5, 37, 15,
  1,  0, 14,  8, 49, 21,  4
), nrow=8, byrow=TRUE)
rownames(mat) <- c("KO_Sample_01", "KO_Sample_02", "KO_Sample_03", "KO_Sample_04",
                   "WT_Sample_01", "WT_Sample_02", "WT_Sample_03", "WT_Sample_04")
colnames(mat) <- paste0("State_", 1:7)
mat2 <- mat[!rownames(mat) %in% c("KO_Sample_04", "WT_Sample_01"), ] # Exclude outlier samples
KO_mat <- mat2[grepl("^KO", rownames(mat2)), ]
WT_mat <- mat2[grepl("^WT", rownames(mat2)), ]
KO_df <- as.data.frame(KO_mat) %>% rownames_to_column("Sample") %>% mutate(Group="KO")
WT_df <- as.data.frame(WT_mat) %>% rownames_to_column("Sample") %>% mutate(Group="WT")
all_df <- bind_rows(KO_df, WT_df)
print(all_df)
KO_state_sum <- colSums(KO_mat)
WT_state_sum <- colSums(WT_mat)
KO_total <- sum(KO_state_sum)
WT_total <- sum(WT_state_sum)
test_results <- data.frame(State=character(), KO=numeric(), WT=numeric(),
                           p.value=numeric(), method=character(), stringsAsFactors=FALSE)
for(state in colnames(mat2)){
  KO_in <- KO_state_sum[state]
  WT_in <- WT_state_sum[state]
  KO_out <- KO_total - KO_in
  WT_out <- WT_total - WT_in
  test_tab <- matrix(c(KO_in, KO_out, WT_in, WT_out), nrow=2, byrow=FALSE,
                     dimnames=list(Group=c("KO","WT"), Category=c("In","Out")))
    if(any(test_tab < 5)){
    test <- fisher.test(test_tab)
    method <- "Fisher"
  }else{
    test <- chisq.test(test_tab)
    method <- "Chi-square"
  }
  test_results <- rbind(test_results,
                        data.frame(State=state, KO=KO_in, WT=WT_in, p.value=test$p.value, method=method))
}

print(test_results)
# Sample State_1 State_2 State_3 State_4 State_5 State_6 State_7 Group
# 1 KO_Sample_01      30       3      12       3       0      25      24    KO
# 2 KO_Sample_02      13       9      10       2       9      25      29    KO
# 3 KO_Sample_03      15       2      27       5      17      31       0    KO
# 4 WT_Sample_02       5       2      10       2      12      36      30    WT
# 5 WT_Sample_03       8       2      24       6       5      37      15    WT
# 6 WT_Sample_04       1       0      14       8      49      21       4    WT
#          State KO WT      p.value     method
# State_1 State_1 58 14 6.180257e-08 Chi-square
# State_2 State_2 14  4 2.838793e-02     Fisher
# State_3 State_3 49 48 1.000000e+00 Chi-square
# State_4 State_4 10 16 3.157422e-01 Chi-square
# State_5 State_5 26 66 9.365340e-06 Chi-square
# State_6 State_6 81 94 2.780359e-01 Chi-square
# State_7 State_7 53 49 7.436028e-01 Chi-square

# Sample State_1 State_2 State_3 State_4 State_5 State_6 State_7 Group
# 1 KO_Sample_01      30       3      12       3       0      25      24    KO
# 2 KO_Sample_02      13       9      10       2       9      25      29    KO
# 3 KO_Sample_03      15       2      27       5      17      31       0    KO
# 4 KO_Sample_04       0       1      10      14      30      39       3    KO
# 5 WT_Sample_01      26       0      11       9      16      25      10    WT
# 6 WT_Sample_02       5       2      10       2      12      36      30    WT
# 7 WT_Sample_03       8       2      24       6       5      37      15    WT
# 8 WT_Sample_04       1       0      14       8      49      21       4    WT

# State  KO  WT    p.value     method
# State_1 State_1  58  40 0.06618321 Chi-square
# State_2 State_2  15   4 0.01780235     Fisher
# State_3 State_3  59  59 1.00000000 Chi-square
# State_4 State_4  24  25 1.00000000 Chi-square
# State_5 State_5  56  82 0.01892309 Chi-square
# State_6 State_6 120 119 1.00000000 Chi-square
# State_7 State_7  56  59 0.83985859 Chi-square



## Find Osteoclast?, failed; find Csf1r+Tnfrsf11a+ monocyte C21====
saveRDS(FSH_H2_4_pair_Integrate,"FSH_H2_4_pair_Integrate.rds")
levels(FSH_H2_4_pair_Integrate)
Idents(FSH_H2_4_pair_Integrate) <- "SCT_snn_res.1"
levels(FSH_H2_4_pair_Integrate)
OC_genes <- c("Cd14", "Csf1r", "Tnfrsf11a",  "Nfatc1", "Fos",
              "Acp5", "Dcstamp", "Ocstamp", "Atp6v0d2", 
              "Ctsk", "Atp6v1h", "Itgav", "Itgb3", "Car2")
DefaultAssay(FSH_H2_4_pair_Integrate) <- "integrated"
set.seed(101)
FSH_H2_4_pair_Integrate<- RunPCA(FSH_H2_4_pair_Integrate, verbose = F,npcs = 50)
ElbowPlot(FSH_H2_4_pair_Integrate,ndims = 50)
FSH_H2_4_pair_Integrate <- FindNeighbors(FSH_H2_4_pair_Integrate,reduction="pca",dims = 1:50,k.param=round(sqrt(ncol(FSH_H2_4_pair_Integrate))))
FSH_H2_4_pair_Integrate <- FindClusters (FSH_H2_4_pair_Integrate, resolution = 2.5)
FSH_H2_4_pair_Integrate <- RunUMAP(FSH_H2_4_pair_Integrate,reduction = 'pca',n.neighbors = round(sqrt(ncol(FSH_H2_4_pair_Integrate))),dims = 1:50,seed.use = 101)
FSH_H2_4_pair_Integrate <- readRDS("D:/Sequencing_Analysis_Folder_FSH/R_Data_Analysis_FSH_H2_scRNA_seq/Revised/FSH_H2_4_pair_Integrate.rds")
DefaultAssay(FSH_H2_4_pair_Integrate) <- "RNA"
DotPlot(FSH_H2_4_pair_Integrate,features =c("Alpl","Col1a1","Sp7","Bglap","Ibsp"),cols = c("blue","red"))+coord_flip()
DotPlot(FSH_H2_4_pair_Integrate,features =c("Csf1r","Tnfrsf11a"),cols = c("blue","red"))+coord_flip()
DotPlot(FSH_H2_4_pair_Integrate,features =c("Tnfrsf11a"),cols = c("blue","red"))+coord_flip()
DimPlot(FSH_H2_4_pair_Integrate,label = T)
FeaturePlot(FSH_H2_4_pair_Integrate,features =c("Tnfrsf11a","Csf1r"),order = T,pt.size = 1,cols =c("blue","red"),min.cutoff = 'q10',max.cutoff = 'q90' )
VlnPlot(FSH_H2_4_pair_Integrate,features =c("Tnfrsf11a","Csf1r"),pt.size = 0)
cells_to_highlight <- WhichCells(FSH_H2_4_pair_Integrate, ident = 23)
DimPlot(FSH_H2_4_pair_Integrate,label = T,cells.highlight=cells_to_highlight)
DimPlot(FSH_H2_4_pair_Integrate,label = T)
DefaultAssay(FSH_H2_4_pair_Integrate) <- "RNA"
DotPlot(FSH_H2_4_pair_Integrate,features =OC_genes)+RotatedAxis()
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Cd14",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Csf1r",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Tnfrsf11a",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Nfatc1",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Acp5",order = T,pt.size = 0.8,max.cutoff = 'q90')
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Dcstamp",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Ocstamp",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Atp6v0d2",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Ctsk",order = T,pt.size = 0.8,max.cutoff = 'q90')
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Atp6v1h",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Itgav",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Itgb3",order = T,pt.size = 0.8)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Car2",order = T,pt.size = 0.8,max.cutoff = 'q90')
FeaturePlot(FSH_H2_4_pair_Integrate,features = OC_genes,order = T,pt.size = 0.8,ncol = 4)
DotPlot(FSH_H2_4_pair_Integrate,features ="Cd14")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Csf1r")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Tnfrsf11a")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Nfatc1")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Acp5")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Dcstamp")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Ocstamp")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Atp6v0d2")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Ctsk")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Atp6v1h")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Itgav")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Itgb3")+RotatedAxis()
DotPlot(FSH_H2_4_pair_Integrate,features ="Car2")+RotatedAxis()
table(FSH_H2_4_pair_Integrate$Samples,FSH_H2_4_pair_Integrate$integrated_snn_res.2.5)
table(FSH_H2_4_pair_Integrate$Samples)
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Tcirg1",order = T,pt.size = 0.8,max.cutoff = 'q90')
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Atp6v0d2",order = T,pt.size = 0.8,max.cutoff = 'q90')
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Atp6i",order = T,pt.size = 0.8,max.cutoff = 'q90')
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Clcn7",order = T,pt.size = 0.8,max.cutoff = 'q90')
FeaturePlot(FSH_H2_4_pair_Integrate,features = "Acp5",order = T,pt.size = 0.8,max.cutoff = 'q90')
DefaultAssay(FSH_H2_4_pair_Integrate) <- "RNA"
levels(FSH_H2_4_pair_Integrate)
FSH_H2_4_pair_Integrate_C38_markers <- FindAllMarkers(FSH_H2_4_pair_Integrate,only.pos = T,min.pct = 0.25,logfc.threshold = 0.5)
saveRDS(FSH_H2_4_pair_Integrate_C38_markers,"FSH_H2_4_pair_Integrate_C38_markers.rds")
write.csv(FSH_H2_4_pair_Integrate_C38_markers,"FSH_H2_4_pair_Integrate_C38_markers.csv")
head(FSH_H2_4_pair_Integrate_C38_markers )
# GO analysis
library(dplyr)
library(clusterProfiler)
library(org.Mm.eg.db)
library(ggplot2)
top50_markers_list <- FSH_H2_4_pair_Integrate_C38_markers %>%
  filter(p_val_adj < 0.05) %>%
  group_by(cluster) %>%
  arrange(desc(avg_log2FC), .by_group = TRUE) %>%
  slice_head(n = 50) %>%
  group_split()
for(i in seq_along(top50_markers_list)){
  this_cluster <- unique(top50_markers_list[[i]]$cluster)
  genes <- top50_markers_list[[i]]$gene
  
  # SYMBOLto ENTREZ
  entrez_ids <- bitr(genes, fromType="SYMBOL", toType="ENTREZID", OrgDb=org.Mm.eg.db)
  entrez_ids <- unique(entrez_ids$ENTREZID)
  
  if(length(entrez_ids) < 5) next  # 跳过基因太少的cluster
  
  # GO BP
  ego <- enrichGO(gene = entrez_ids,
                  OrgDb = org.Mm.eg.db,
                  keyType = "ENTREZID",
                  ont = "BP",
                  pAdjustMethod = "BH",
                  qvalueCutoff = 0.05,
                  readable = TRUE)
  if(is.null(ego) || nrow(ego@result) == 0) next
  
  # top ten
  plot_df <- ego@result[1:min(10, nrow(ego@result)), ]
  
  # visualization
  ggplot(plot_df, aes(x = reorder(Description, Count), y = Count, fill = -log10(p.adjust))) +
    geom_bar(stat = "identity") +
    coord_flip() +
    labs(title = paste0("Cluster ", this_cluster, " Top10 GO BP"),
         x = "GO Term", y = "Gene Count") +
    theme_bw() +
    scale_fill_gradient(low="skyblue", high="red") -> p
  
  print(p)  
  ggsave(paste0("D://Sequencing_Analysis_Folder_FSH/R_Data_Analysis_FSH_H2_scRNA_seq/Revised/GOBP_plots/Cluster_", this_cluster, "_top10_GOBP.pdf"), p, width=8, height=5) # 如需保存
}

FSH_H2_4_pair_Integrate$Conditions <- ifelse(
  grepl("^WT_", FSH_H2_4_pair_Integrate$Samples), "WT", "KO"
)

FSH_H2_4_pair_Integrate_C21 <- subset(FSH_H2_4_pair_Integrate,idents="21",invert=F)
Idents(FSH_H2_4_pair_Integrate_C21) <- "Conditions"
levels(FSH_H2_4_pair_Integrate_C21)
DimPlot(FSH_H2_4_pair_Integrate_C21)
DotPlot(FSH_H2_4_pair_Integrate_C21,features = c("Csf1r","Tnfrsf11a"))
FeaturePlot(FSH_H2_4_pair_Integrate_C21,features = c("Csf1r","Tnfrsf11a"),blend = T,order = T)
FSH_H2_4_pair_Integrate_C21_WT_KO_markers <- FindAllMarkers(FSH_H2_4_pair_Integrate_C21,only.pos = T,min.pct = 0.25,logfc.threshold = 0.25)
saveRDS(FSH_H2_4_pair_Integrate_C21_WT_KO_markers,"FSH_H2_4_pair_Integrate_C21_WT_KO_markers.rds")
write.csv(FSH_H2_4_pair_Integrate_C21_WT_KO_markers,"FSH_H2_4_pair_Integrate_C21_WT_KO_markers.csv")
# GO analysis，tool is on https://biit.cs.ut.ee/gprofiler/gost
FSH_H2_4_pair_Integrate_C21
set.seed(101)
DefaultAssay(FSH_H2_4_pair_Integrate_C21) <- "integrated"
FSH_H2_4_pair_Integrate_C21<- RunPCA(FSH_H2_4_pair_Integrate_C21, verbose = F,npcs = 50)
ElbowPlot(FSH_H2_4_pair_Integrate_C21,ndims = 50)
FSH_H2_4_pair_Integrate_C21 <- FindNeighbors(FSH_H2_4_pair_Integrate_C21,reduction="pca",dims = 1:50,k.param=round(sqrt(ncol(FSH_H2_4_pair_Integrate_C21))))
FSH_H2_4_pair_Integrate_C21 <- FindClusters (FSH_H2_4_pair_Integrate_C21, resolution = 2.51)
FSH_H2_4_pair_Integrate_C21 <- RunUMAP(FSH_H2_4_pair_Integrate_C21,reduction = 'pca',n.neighbors = round(sqrt(ncol(FSH_H2_4_pair_Integrate_C21))),dims = 1:50,seed.use = 101)
DimPlot(FSH_H2_4_pair_Integrate_C21,label = T)
DefaultAssay(FSH_H2_4_pair_Integrate_C21) <- "RNA"
DotPlot(FSH_H2_4_pair_Integrate_C21,features = c("Csf1r","Tnfrsf11a"))
saveRDS(FSH_H2_4_pair_Integrate_C21,"FSH_H2_4_pair_Integrate_C21.rds")

## Find chondrocyte like population====
CHC_markers <- c("Col2a1","Acan","Matn1","Col10a1")
DefaultAssay(FSH_H2_4_pair_OB_Integrate) <- "RNA"
Idents(FSH_H2_4_pair_OB_Integrate) <- "integrated_snn_res.0.1"
DotPlot(FSH_H2_4_pair_OB_Integrate,features =CHC_markers)+RotatedAxis()
FeaturePlot(FSH_H2_4_pair_OB_Integrate,features =CHC_markers,order = F,ncol = 2,pt.size = 0.1,cols = c("blue","red"))
FSH_H2_4_pair_OB_Integrate_C4_subset <- subset(FSH_H2_4_pair_OB_Integrate,idents="4",invert=F)
Idents(FSH_H2_4_pair_OB_Integrate_C4_subset) <- "Conditions"
DotPlot(FSH_H2_4_pair_OB_Integrate_C4_subset,features =CHC_markers)+RotatedAxis()
table(FSH_H2_4_pair_OB_Integrate_C4_subset$Conditions)
saveRDS(FSH_H2_4_pair_OB_Integrate_C4_subset,"FSH_H2_4_pair_OB_Integrate_C4_subset.rds")
FSH_H2_4_pair_OB_Integrate
levels(FSH_H2_4_pair_OB_Integrate)
FSH_H2_4_pair_OB_Integrate_CHC <- subset(FSH_H2_4_pair_OB_Integrate,idents=4,invert=F)
DefaultAssay(FSH_H2_4_pair_OB_Integrate_CHC) <- "RNA"
Idents(FSH_H2_4_pair_OB_Integrate_CHC) <- "Conditions"
levels(FSH_H2_4_pair_OB_Integrate_CHC)
DotPlot(FSH_H2_4_pair_OB_Integrate_CHC,features = c("Col2a1","Sox9","Acan"))
table(FSH_H2_4_pair_OB_Integrate_CHC$Conditions)
FSH_H2_4_pair_OB_Integrate_CHC_WT_vs_KO_markers <- FindAllMarkers(FSH_H2_4_pair_OB_Integrate_CHC,only.pos = T,min.pct = 0.25,logfc.threshold = 0.25,max.cells.per.ident = 17)
write.csv(FSH_H2_4_pair_OB_Integrate_CHC_WT_vs_KO_markers,"FSH_H2_4_pair_OB_Integrate_CHC_WT_vs_KO_markers.csv")
dittoSeq::dittoBoxPlot(FSH_H2_4_pair_OB_Integrate_CHC,"Acan","Conditions")
# GO analysis，tool is on https://biit.cs.ut.ee/gprofiler/gost

## Find osteocyte populations====
setwd("D:/Sequencing_Analysis_Folder_FSH/R_Data_Analysis_FSH_H2_scRNA_seq/Revised")
Osteocyte_markers <- c("Sost","Dmp1","Phex","Fam20c","Pdpn","Gja1","Dkk1")
Idents(FSH_H2_4_pair_OB_Integrate) <- "Fusion_clusters"
levels(FSH_H2_4_pair_OB_Integrate)
DefaultAssay(FSH_H2_4_pair_OB_Integrate) <- "RNA"
DotPlot(FSH_H2_4_pair_OB_Integrate,features =Osteocyte_markers,cols =c("blue","red") )+RotatedAxis()
levels(FSH_H2_4_pair_OB_Integrate)
table(FSH_H2_4_pair_OB_Integrate$Fusion_clusters,FSH_H2_4_pair_OB_Integrate$Conditions)
FSH_H2_4_pair_OB_Integrate_S3_subset <- subset(FSH_H2_4_pair_OB_Integrate,idents="S3",invert=F)
DefaultAssay(FSH_H2_4_pair_OB_Integrate_S3_subset) <- "RNA"
Idents(FSH_H2_4_pair_OB_Integrate_S3_subset) <- "Conditions"
levels(FSH_H2_4_pair_OB_Integrate_S3_subset)
DotPlot(FSH_H2_4_pair_OB_Integrate_S3_subset,features = Osteocyte_markers)
Osteocyte_markers_selected <- c("Sost","Phex","Pdpn","Gja1","Dkk1")
DotPlot(FSH_H2_4_pair_OB_Integrate_S3_subset,features = Osteocyte_markers_selected)
table(FSH_H2_4_pair_OB_Integrate_S3_subset$Conditions)
Idents(FSH_H2_4_pair_OB_Integrate_S3_subset) <- "Conditions"
levels(FSH_H2_4_pair_OB_Integrate_S3_subset)
table(FSH_H2_4_pair_OB_Integrate_S3_subset$Conditions)
DefaultAssay(FSH_H2_4_pair_OB_Integrate_S3_subset) <- "RNA"
FSH_H2_4_pair_OB_Integrate_S3_subset_WT_KO_markers <- FindAllMarkers(FSH_H2_4_pair_OB_Integrate_S3_subset,logfc.threshold = 0.1,min.pct = 0.1,only.pos = T)
write.csv(FSH_H2_4_pair_OB_Integrate_S3_subset_WT_KO_markers,"FSH_H2_4_pair_OB_Integrate_S3_subset_WT_KO_markers.csv")
saveRDS(FSH_H2_4_pair_OB_Integrate_S3_subset_WT_KO_markers,"FSH_H2_4_pair_OB_Integrate_S3_subset_WT_KO_markers.rds")
saveRDS(FSH_H2_4_pair_OB_Integrate_S3_subset,"FSH_H2_4_pair_OB_Integrate_S3_subset.rds")
# GO analysis，tool is on https://biit.cs.ut.ee/gprofiler/gost





