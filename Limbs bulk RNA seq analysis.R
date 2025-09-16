### FSH_H2_Project, Bulk RNA sequencing analysis
### Samples, enzymized limb cells from WT#1, WT#2, WT#3, cKO#1, cKO#2, cKO#3

### load the following packages

library(DESeq2)
library(dplyr)
library(ggplot2)
library(pheatmap)
library(clusterProfiler)
library(EnhancedVolcano)
library(DOSE)
library(edgeR)
library(limma)
library(vsn)
library(RColorBrewer)
library(PoiClaClu)
library(AnnotationDbi)
library(BiocManager)
library(org.Mm.eg.db)
library(pathview)
library(paletteer)
library(ggforce)

## Read the raw counts matrix
Raw_counts <- readRDS("Raw_counts.rds")

## Analysis preparation
SampleID=colnames(Raw_counts)
Condition<-c("WT","WT","WT","cKO","cKO","cKO")
coldata<-data.frame(SampleID,Condition)

## Construct DESeqDataSet object
dds <- DESeqDataSetFromMatrix(countData = Raw_counts,
                              colData = coldata,
                              design= ~ Condition)

## quality control, eliminate genes with expressions less than 10 counts among 6 samples
nrow(dds)
keep <- rowSums(counts(dds)) >= 10
dds <- dds[keep,]
nrow(dds) # after QC, 17212 gens were kept

## data transform preparation
lambda <- 10^seq(from = -1, to = 2, length = 1000)
cts <- matrix(rpois(1000*100, lambda), ncol = 100)
meanSdPlot(cts, ranks = FALSE)
log.cts.one <- log2(cts + 1) 
meanSdPlot(log.cts.one, ranks = FALSE)

## rlog method data transform
rld <- rlog(dds, blind=FALSE)
head(assay(rld), 3)


## transformed data visulization
dds <- estimateSizeFactors(dds)
df <- bind_rows(
  as_data_frame(log2(counts(dds, normalized=TRUE)[, 1:2]+1)) %>%
    mutate(transformation = "log2(x + 1)"),
    as_data_frame(assay(rld)[, 1:2]) %>% mutate(transformation = "rlog"))
colnames(df)[1:2] <- c("x", "y")  
lvls <- c("log2(x + 1)", "vst", "rlog")
df$transformation <- factor(df$transformation, levels=lvls)
ggplot(df, aes(x = x, y = y)) + geom_hex(bins = 80) +
  coord_fixed() + facet_grid( . ~ transformation)  


## Principal component analysis, PCA
pcadata<-plotPCA(rld, intgroup=c("Condition"),returnData = TRUE)
percentVar <- round(100 * attr(pcadata, "percentVar")) 
percentage<-paste(colnames(pcadata),"(", paste(as.character(percentVar), "%", ")", sep=""))
p1<-ggplot(pcadata, aes(x = PC1, y = PC2))+
  geom_point(aes(x = PC1, y = PC2, col = Condition,shape=Condition),size=5)+
  xlab(paste0("PC1: ", percentVar[1], "% variance"))+ 
  ylab(paste0("PC2: ", percentVar[2], "% variance"))+
  ggtitle("PCA Clustering")+
  theme_bw()+ 
  scale_color_manual(breaks = c("WT","cKO"),values = c("WT"="#00A087","cKO"="#CD534C"))+
  theme(panel.grid.minor = element_blank(),axis.line = element_line(colour = "black",size = 1),
        axis.title =element_text(size = 10,color = "black",face = 'plain'),
        axis.text = element_text(size = 10,colour="black",face = 'plain',vjust =0.5,hjust = 0.5),
        legend.title = element_blank(),
        legend.text = element_text(size = 10,colour = 'black'),
        legend.key = element_blank(),
        panel.background = element_blank(),
        plot.title = element_text(size = 10,color = 'black',face = 'plain',hjust = 0.5)
  )


p1+xlim(-25,25)+ylim(-15,15)


## Differentiatially expressed genes
dds <- DESeq(dds)
res <- results(dds) 
res # WT vs cKO 
write.csv(res,"DEGs.csv")
summary(res) 
res.05 <- results(dds, alpha = 0.05)
table(res.05$padj < 0.05)
summary(res.05)


## Browse genes expression
plotCounts(dds, gene = "Aebp1", intgroup=c("Condition")) 
plotCounts(dds, gene = "Aebp1", intgroup=c("Condition"),returnData = T)
Eef1b2_exp

plotCounts(dds, gene = "Alpl", intgroup=c("Condition")  )
plotCounts(dds, gene = "Sp7", intgroup=c("Condition")   )
plotCounts(dds, gene = "Spp1", intgroup=c("Condition")  )
plotCounts(dds, gene = "Runx2", intgroup=c("Condition") )
plotCounts(dds, gene = "Col1a1", intgroup=c("Condition"))
plotCounts(dds, gene = "Bglap", intgroup=c("Condition") )
plotCounts(dds, gene = "Ibsp", intgroup=c("Condition")  )
plotCounts(dds, gene = "Sost", intgroup=c("Condition")  )


plotCounts(dds, gene = "Ctnnb1", intgroup=c("Condition"))
plotCounts(dds, gene = "Tcf7", intgroup=c("Condition"))
plotCounts(dds, gene = "Lef1", intgroup=c("Condition"))

plotCounts(dds, gene = "Axin2", intgroup=c("Condition"))
plotCounts(dds, gene = "Lrp5", intgroup=c("Condition"))



plotCounts(dds, gene = "Lrp5", intgroup=c("Condition"))
plotCounts(dds, gene = "Lrp6", intgroup=c("Condition"))
plotCounts(dds, gene = "Fzd4", intgroup=c("Condition"))
plotCounts(dds, gene = "Fzd5", intgroup=c("Condition"))
plotCounts(dds, gene = "Fzd6", intgroup=c("Condition"))
plotCounts(dds, gene = "Wnt1", intgroup=c("Condition"))
p2 <- plotCounts(dds, gene = "Acan", intgroup=c("Condition"),returnData = T)
p2

## volcano plot

res1<- results(dds,alpha = 0.05)
head(res1,10)
# WT vs cKO 
res1<-as.data.frame(res1)
if(T){
  log2FoldChange_t=0.5 
  res1$g=ifelse(res1$padj>0.05,'STABLE',
                ifelse( res1$log2FoldChange > log2FoldChange_t,'UP',
                        ifelse( res1$log2FoldChange < -log2FoldChange_t,'DOWN','STABLE') )
  )
}
res1$g=factor(res1$g,levels=c("UP","DOWN","STABLE"))
write.csv(res1,"WT vs cKO 0.05.csv")
p5<-ggplot(res1,aes(x=res1$log2FoldChange,y=-log10(res1$padj)),label = symbol,)+
  geom_point(aes(color=res1$g))+
  scale_color_manual(values = c('UP'='red','DOWN'='blue','STABLE'='grey'))+
  labs(x='log2(Fold Change)',y='-log10(adjust.p.value)')+
  geom_hline(yintercept = -log10(0.05),linetype=4)+
  geom_vline(xintercept = c(-0.5,0.5),linetype=4)+
  xlim(-6,6)+
  ylim(-0.5,10)+
  theme(plot.title = element_text(size = 18,face='plain',vjust = 0.5,hjust = 0.5),
        legend.position = "none",
        axis.ticks.x=element_blank(),
        axis.text.x=element_text(size = 18,colour= 'black',vjust =0.5,hjust = 0.5),
        axis.text.y=element_text(size = 18,colour= 'black',vjust =0.5,hjust = 0.5),
        axis.title.x=element_text(size = 18,colour= 'black',vjust =0.5,hjust = 0.5),
        axis.title.y=element_text(size = 18,colour= 'black',vjust =0.5,hjust = 0.5),
        panel.background = element_rect(fill = 'transparent',colour = 'black'),
        panel.border = element_rect(fill='transparent' ,colour = 'black'))
p5


## GO analysis
resSig <- subset(res, padj < 0.05)
a <- 1
genes_to_test <- rownames(resSig[resSig$log2FoldChange > a,])
GO_results <- enrichGO(gene=genes_to_test,OrgDb = "org.Mm.eg.db",keyType = "SYMBOL",ont = "BP")
# Visualization
GOPlots <- plot(barplot(GO_results,showCategory = 15))



## Nomalized expressions for GSEA 
dds <- estimateSizeFactors(dds)
sizeFactors(dds)
normalized_counts <- counts(dds, normalized=TRUE)
write.csv(normalized_counts, file="normalized_counts.csv")




## Representative heatmap
Selected_genes<- read.table("Wnt Genes.txt")
Selected_genes<- Selected_genes[,1]
allgene <- as.data.frame(rld@assays@data@listData[[1]])
allgene$symbol=rownames(allgene)
Heatgenes=allgene[which(allgene$symbol %in% Selected_genes),]
Heatgenes=Heatgenes[,-9]
annotation_col =data.frame(Group = rep(c("WT", "cKO"), c(4,4)))
rownames(annotation_col)=colnames(Heatgenes)
p1<-pheatmap(Heatgenes, scale="row",
             color = colorRampPalette(paletteer_d("dichromat::DarkRedtoBlue_18"))(256),
             border_color = NA,
             cluster_rows=T, treeheight_row = 0,
             show_rownames=T,fontsize_row=15,
             fontsize = 5,
             show_colnames = F,
             cluster_cols=F,
             cellwidth = 15,cellheight = 15,
             annotation_col = annotation_col,
             annotation_colors = list(Group=c('NC'='green4','si-E2'='Red3')),
)
p1


# for GSEA
dds <- estimateSizeFactors(dds)
sizeFactors(dds)
normalized_counts <- counts(dds, normalized=TRUE)
write.csv(normalized_counts, file="WT234_vs_cKO123_normalized_counts.csv")









