### https://rdrr.io/cran/digitalDLSorteR/f/vignettes/newModels.Rmd
### https://diegommcc.github.io/digitalDLSorteR/articles/realModelWorkflow-hq.html

library(SummarizedExperiment)
library(SingleCellExperiment)
library(digitalDLSorteR)
library(ggplot2)
library(dplyr)
library(keras)
library(reticulate)
library(tensorflow)
library(Seurat)

levels(WT_01)
new_idents <- c("WT_01_C00",
                "WT_01_C01",
                "WT_01_C02",
                "WT_01_C03",
                "WT_01_C04",
                "WT_01_C05",
                "WT_01_C06",
                "WT_01_C07",
                "WT_01_C08",
                "WT_01_C09",
                "WT_01_C10",
                "WT_01_C11",
                "OB",
                "WT_01_C13",
                "WT_01_C14",
                "WT_01_C15")
names(new_idents) <- levels(WT_01)
WT_01 <- RenameIdents(WT_01, new_idents)
WT_01[["Idents_For_DDLS"]] <- WT_01@active.ident

levels(WT_02)
new_idents <- c("WT_02_C00",
                "WT_02_C01",
                "WT_02_C02",
                "WT_02_C03",
                "WT_02_C04",
                "WT_02_C05",
                "WT_02_C06",
                "WT_02_C07",
                "WT_02_C08",
                "WT_02_C09",
                "WT_02_C10",
                "WT_02_C11",
                "WT_02_C12",
                "WT_02_C13",
                "OB",
                "WT_02_C15",
                "WT_02_C16",
                "WT_02_C17")
names(new_idents) <- levels(WT_02)
WT_02 <- RenameIdents(WT_02, new_idents)
WT_02[["Idents_For_DDLS"]] <- WT_02@active.ident

levels(WT_03)
new_idents <- c("WT_03_C00",
                "WT_03_C01",
                "WT_03_C02",
                "WT_03_C03",
                "WT_03_C04",
                "WT_03_C05",
                "WT_03_C06",
                "WT_03_C07",
                "WT_03_C08",
                "WT_03_C09",
                "WT_03_C10",
                "WT_03_C11",
                "WT_03_C12",
                "OB",
                "WT_03_C14",
                "WT_03_C15",
                "WT_03_C16",
                "WT_03_C17",
                "WT_03_C18")
names(new_idents) <- levels(WT_03)
WT_03 <- RenameIdents(WT_03, new_idents)
WT_03[["Idents_For_DDLS"]] <- WT_03@active.ident

levels(WT_04)
new_idents <- c("WT_04_C00",
                "WT_04_C01",
                "WT_04_C02",
                "WT_04_C03",
                "WT_04_C04",
                "WT_04_C05",
                "WT_04_C06",
                "WT_04_C07",
                "WT_04_C08",
                "WT_04_C09",
                "WT_04_C10",
                "WT_04_C11",
                "OB",
                "WT_04_C13")
names(new_idents) <- levels(WT_04)
WT_04 <- RenameIdents(WT_04, new_idents)
WT_04[["Idents_For_DDLS"]] <- WT_04@active.ident

DefaultAssay(WT_01) <- "RNA"
DefaultAssay(WT_02) <- "RNA"
DefaultAssay(WT_03) <- "RNA"
DefaultAssay(WT_04) <- "RNA"


WT_01 <- SCTransform(WT_01, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
WT_02 <- SCTransform(WT_02, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
WT_03 <- SCTransform(WT_03, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)
WT_04 <- SCTransform(WT_04, method = "glmGamPoi", vst.flavor="v2",vars.to.regress = c("percent_mito"), verbose = T) %>% RunPCA(npcs = 50, verbose = FALSE)




combine.list <- list(WT_01=WT_01,
                     WT_02=WT_02,
                     WT_03=WT_03,
                     WT_04=WT_04)

features <- SelectIntegrationFeatures(object.list = combine.list, nfeatures = 3000)
combine.list <- PrepSCTIntegration(object.list = combine.list, anchor.features = features)
combine.anchors <- FindIntegrationAnchors(object.list = combine.list, normalization.method = "SCT",anchor.features = features)
FSH_H2_4_pair_OB_Integrate_for_DDLS <- IntegrateData(anchorset = combine.anchors, normalization.method = "SCT")
FSH_H2_4_pair_Integrate_for_DDLS <- FSH_H2_4_pair_OB_Integrate_for_DDLS

DefaultAssay(FSH_H2_4_pair_Integrate_for_DDLS) <- "integrate"
FSH_H2_4_pair_Integrate_for_DDLS <-  RunPCA(FSH_H2_4_pair_Integrate_for_DDLS, verbose = T, npcs = 50)
FSH_H2_4_pair_Integrate_for_DDLS
FSH_H2_4_pair_Integrate_for_DDLS <- FindNeighbors(FSH_H2_4_pair_Integrate_for_DDLS,dims = 1:50,k.param =223)
FSH_H2_4_pair_Integrate_for_DDLS <- FindClusters(FSH_H2_4_pair_Integrate_for_DDLS,resolution = 1)
FSH_H2_4_pair_Integrate_for_DDLS = RunUMAP(FSH_H2_4_pair_Integrate_for_DDLS, dims = 1:50, verbose = T,n.neighbors =223)

p1 <- DimPlot(FSH_H2_4_pair_Integrate_for_DDLS,label = T,pt.size = 0.5)
p2 <- DimPlot(FSH_H2_4_pair_Integrate_for_DDLS,label = T,pt.size = 0.5,group.by = "Idents_For_DDLS")
p1|p2

FSH_H2_4_pair_Integrate_for_DDLS[["Idents_For_DDLS_OB12_res1"]] <- FSH_H2_4_pair_Integrate_for_DDLS@active.ident

saveRDS(FSH_H2_4_pair_Integrate_for_DDLS,"FSH_H2_4_pair_Integrate_for_DDLS.rds")

installTFpython(install.conda = TRUE)

tensorflow::install_tensorflow(
  method = "conda", 
  conda = reticulate::conda_binary("auto"), 
  envname = "digitaldlsorter-env", 
  version = "2.6.0-cpu"
)

# load scRNA seq data and BulkRNA seq data
set.seed(101)

colnames(FSH_H2_4_pair_Integrate_for_DDLS)

DefaultAssay(FSH_H2_4_pair_Integrate_for_DDLS) <- "RNA"
Idents(FSH_H2_4_pair_Integrate_for_DDLS) <- "Idents_For_DDLS_OB12_res1"
FSH_H2_4_pair_Integrate_for_DDLS[["Cell_ID"]] <- colnames(FSH_H2_4_pair_Integrate_for_DDLS)
FSH_H2_4_pair_Integrate_for_DDLS
Idents(FSH_H2_4_pair_Integrate_for_DDLS)

DefaultAssay(FSH_H2_4_pair_Integrate_for_DDLS) <- "RNA"
##Join layers
FSH_H2_4_pair_Integrate_for_DDLS_New<- JoinLayers(FSH_H2_4_pair_Integrate_for_DDLS, overwrite = TRUE)


FSH_H2_4_pair_Integrate_for_DDLS_sce <- as.SingleCellExperiment(FSH_H2_4_pair_Integrate_for_DDLS_New,assay = "RNA")

colData(FSH_H2_4_pair_Integrate_for_DDLS_sce)
rowData(FSH_H2_4_pair_Integrate_for_DDLS_sce)
rowData(FSH_H2_4_pair_Integrate_for_DDLS_sce) <- DataFrame(SYMBOL = rownames(FSH_H2_4_pair_Integrate_for_DDLS_sce))
FSH_H2_4_pair_Integrate_for_DDLS_sce

beepr::beep(8)

## Read the raw counts matrix
Raw_counts <- readRDS("Raw_counts.rds")
Raw_counts <- Raw_counts[,1:3]
## Analysis preparation
SampleID=colnames(Raw_counts)
Condition<-c("WT","WT","WT")
coldata<-data.frame(SampleID,Condition)

## Construct DESeqDataSet object
dds <- DESeqDataSetFromMatrix(countData = Raw_counts,
                              colData = coldata,
                              design= ~ 1)

## quality control, eliminate genes with expressions less than 10 counts among 6 samples
nrow(dds)
keep <- rowSums(counts(dds)) >= 10
dds <- dds[keep,]



colData(dds)
rowData(dds)
rowData(dds) <- DataFrame(SYMBOL = rownames(dds))
colSums(counts(dds))


length(FSH_H2_4_pair_Integrate_for_DDLS_sce@assays@data@listData[["counts"]]@Dimnames[[1]])

FSH_H2_4_pair_Integrate_for_DDLS_sce@assays@data@listData[["counts"]]@Dim[1]
set.seed(101)
DDLS_MS_Limb_FSH_H2 <- createDDLSobject(
  sc.data = FSH_H2_4_pair_Integrate_for_DDLS_sce,
  sc.cell.ID.column = "Cell_ID",
  sc.gene.ID.column = "SYMBOL",
  sc.cell.type.column = "Idents_For_DDLS_OB12_res1",
  bulk.data = dds,
  bulk.sample.ID.column = "SampleID",
  bulk.gene.ID.column <- "SYMBOL",
  filter.mt.genes = "^mt-",
  sc.filt.genes.cluster = F,
  sc.log.FC = F,
  sc.min.counts = 1,
  sc.min.mean.counts=1,
  sc.min.cells = 1,
  bulk.min.counts = 1,
  bulk.min.samples = 1,
  verbose = TRUE, 
  project = "DDLS_MS_Limb_FSH_H2_Project"  
)

# 根据单细胞测序数据，算出各个细胞群的比例范围，作为该步骤生成的伪bulk数据的依据
table(FSH_H2_4_pair_Integrate_for_DDLS$orig.ident,FSH_H2_4_pair_Integrate_for_DDLS$Idents_For_DDLS_OB12_res1)
cellproportions <- as.data.frame(table(FSH_H2_4_pair_Integrate_for_DDLS$orig.ident,FSH_H2_4_pair_Integrate_for_DDLS$Idents_For_DDLS_OB12_res1))
write.csv(cellproportions,"cellproportions.csv")
levels(FSH_H2_4_pair_Integrate_for_DDLS)
Idents(FSH_H2_4_pair_Integrate_for_DDLS) <- "Idents_For_DDLS_OB12_res1"


probMatrix <- data.frame(
  Idents_For_DDLS_OB12_res1 = levels(FSH_H2_4_pair_Integrate_for_DDLS),# 十分重要的地方，"Idents_For_DDLS_OB12_res1"必须与sce中对应的细胞名称的列是一致的
  from = c(8.10,
           4.65,
           6.32,
           3.71,
           4.95,
           3.97,
           4.39,
           2.40,
           4.04,
           2.53,
           2.19,
           1.73,
           2.42,
           1,
           2.28,
           2.30,
           1.57,
           1,
           1.85,
           1.02,
           1.51,
           1,
           1),
  to = c(12.71,
         15.54,
         8.98,
         12.09,
         9.13,
         7.39,
         7.30,
         6.74,
         7.45,
         4.93,
         4.35,
         6.97,
         4.43,
         7.78,
         3.17,
         3.10,
         2.99,
         6.02,
         2.72,
         2.62,
         2.59,
         2.91,
         1.36)
)




DDLS_MS_Limb_FSH_H2 <- generateBulkCellMatrix(
  object = DDLS_MS_Limb_FSH_H2,
  cell.ID.column = "Cell_ID",
  cell.type.column = "Idents_For_DDLS_OB12_res1",# 十分重要的地方，"Idents_For_DDLS_OB12_res1"必须与sce中对应的细胞名称的列是一致的
  prob.design = probMatrix,
  num.bulk.samples = 20000,
  verbose = TRUE
) %>% simBulkProfiles(threads = 2)
# DDLS_MS_Limb_FSH_H2 <- simBulkProfiles(
#   object = DDLS_MS_Limb_FSH_H2, 
#   type.data = "both", 
#   file.backend = "pseudobulk_samples.h5",
#   block.processing = TRUE,
#   block.size = 1000, 
#   threads = 2
# )


saveRDS(DDLS_MS_Limb_FSH_H2,"DDLS_MS_Limb_FSH_H2.rds")

DDLS_MS_Limb_FSH_H2 <- trainDDLSModel(object = DDLS_MS_Limb_FSH_H2, verbose = TRUE)

DDLS_MS_Limb_FSH_H2 <- calculateEvalMetrics(object = DDLS_MS_Limb_FSH_H2)

corrExpPredPlot(
  DDLS_MS_Limb_FSH_H2,
  color.by = "CellType",
  facet.by = "CellType",
  corr = "both", 
  size.point = 0.5
)


beepr::beep(8)


Raw_counts2 <- readRDS("Raw_counts.rds")

## Analysis preparation
SampleID2=colnames(Raw_counts2)
Condition2<-c("WT","WT","WT","KO","KO","KO")
coldata2<-data.frame(SampleID2,Condition2)

## Construct DESeqDataSet object
dds2 <- DESeqDataSetFromMatrix(countData = Raw_counts2,
                              colData = coldata2,
                              design= ~ Condition2)

## quality control, eliminate genes with expressions less than 10 counts among 6 samples
nrow(dds2)
keep2 <- rowSums(counts(dds2)) >= 10
dds2 <- dds2[keep2,]


DDLS_MS_Limb_FSH_H2

DDLS_MS_Limb_FSH_H2 <- deconvDDLSObj(object = DDLS_MS_Limb_FSH_H2, verbose = TRUE,name.data = "dds2")

barPlotCellTypes(DDLS_MS_Limb_FSH_H2, rm.x.text = TRUE)


resDeconvdds <- deconv.results(DDLS_MS_Limb_FSH_H2, name.data = "Bulk.DT")

colData(dds)

data.frame(
  Sample = rownames(resDeconvdds),
  TypeSample = colData(dds2)[["Condition2"]]
) %>% cbind(resDeconvdds) %>% 
  reshape2::melt() %>% filter(!TypeSample %in% c("Inj-Sal")) %>% 
  ggplot(aes(x = TypeSample, y = value, fill = variable)) + 
  geom_boxplot() + facet_wrap(~ variable, scales = "free") + 
  scale_fill_manual(values = digitalDLSorteR:::default.colors()) + 
  ggtitle("DDLS_MS_Limb_FSH_H2_Project") + theme_bw() + 
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    legend.title = element_text(face = "bold")
  )


VlnPlot(FSH_H2_4_pair_Integrate_for_DDLS,features = select_markers,pt.size = 0)
DotPlot(FSH_H2_4_pair_Integrate_for_DDLS,features = select_markers)

DDLS_MS_Limb_FSH_H2 <- interGradientsDL(DDLS_MS_Limb_FSH_H2)

top.gradients <- topGradientsCellType(
  DDLS_MS_Limb_FSH_H2, method = "class", top.n.genes = 5
)
sapply(
  top.gradients, \(x) x$Positive
) %>% as.data.frame()

