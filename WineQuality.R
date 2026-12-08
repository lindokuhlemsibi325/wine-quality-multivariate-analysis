# Wine Quality — Multivariate Analysis
# Author: Lindokuhle Msibi
# Course: STA8X02 Multivariate Analysis (Honours)
#
# Sections:
#   1. Data loading & quality grouping
#   2. Descriptive statistics
#   3. Correlation
#   4. PCA
#   5. Hierarchical clustering
#   6. K-means clustering
#   7. LDA


# Packages used:
# install.packages(c("corrplot", "MASS"))
# Figures are drawn at the default RStudio plot size.
set.seed(123)

###########  1. Data loading & quality grouping  ###########
#Set working directory to the folder containing this script
#setwd("C:\\****")
red<-read.csv("winequality-red.csv", sep=';')
white<-read.csv("winequality-white.csv", sep=';')

dim(red) #1599
dim(white) #4898
dim(red)+dim(white) #6497

#add type column and later combine the two
red$type<-"red"
white$type<-"white"

wine<-rbind(red, white)
wine$type<-as.factor(wine$type)

dim(wine) #6497
head(wine)
summary(wine)

summary(wine$quality)

#create quality groups
wine$quality.group<-cut(wine$quality, breaks=c(0, 5, 6, 10), labels=c("Low","Medium","High"))
table(wine$type)
table(wine$quality.group)
table(wine$type, wine$quality.group)




#the 11 chemical variables
chem<-wine[,1:11] #only the chemical measurements
chem.names<-names(chem)
chem.names


###########  2. Descriptive statistics  ###########


#overall means and sds using sapply()
round(sapply(chem, mean), 3)
round(sapply(chem, sd), 3)

#Means by type
aggregate(chem, by=list(Type=wine$type), FUN=mean)

#Boxplots for alcohol, v acidity, r sugar and density
par(mfrow = c(2, 2))
boxplot(alcohol~type, data=wine, main = "Alcohol")
boxplot(volatile.acidity~type, data=wine, main = "Volatile Acidity")
boxplot(residual.sugar~type, data=wine, main = "Residual Sugar")
boxplot(density~type, data=wine, main = "Density")
par(mfrow = c(1, 1))




###########  3. Correlation  ###########
#Correlation matrix
R <- cor(chem)
round(R, 2)

#simple heatmap

library(corrplot)
corrplot(R, method = "number", number.digits = 2)
corrplot(R, method = "color", number.digits = 2)




###########  4. Principal Component Analysis - PCA  ###########

pca <- prcomp(chem, scale. = TRUE) #Standardise
pca

# Summary of variance explained
summary(pca)

# Scree plot
plot(pca, type = "l", main = "Scree Plot")

#Loadings (eigenvectors)
round(pca$rotation[, 1:4], 3)

# Biplot of first two PCs
biplot(pca, scale = 0, cex = 0.6, xlabs = rep(".", nrow(chem)), main = "PCA Biplot")


# Colour points by type (simple way)
plot(pca$x[,1], pca$x[,2],
     col = ifelse(wine$type == "red", "red", "blue"),
     xlab = "PC1", ylab = "PC2",
     main = "PC Scores coloured by Type", pch = 19)
legend("topright", legend = c("red", "white"),
       col = c("red", "blue"), pch = 19)








###########  5. Hierarchical clustering  ###########

#
#Standardise first
chem.std <- scale(chem)

#Distance matrix and hierarchical clustering
d <- dist(chem.std)
hc <- hclust(d, method = "ward.D2")

#Dendrogram
plot(hc, labels = FALSE, main = "Dendrogram (Ward)")

# Cut into 3 clusters
clusters_h <- cutree(hc, k = 3)
table(clusters_h)
table(clusters_h, wine$type)






###########  6. K-means clustering  ###########

set.seed(123)
km <- kmeans(chem.std, centers = 3, nstart = 20)

table(km$cluster)
table(km$cluster, wine$type)
table(km$cluster, wine$quality.group)

# Mean profiles of the clusters
round(aggregate(chem, by = list(Cluster = km$cluster), FUN = mean), 4)





###########  7. Linear Discriminant Analysis  ###########


library(MASS)

#first standardise
wine_std<-wine
wine_std[, chem.names] <- scale(wine[, chem.names])

# LDA to separate red vs white
lda_type <-lda(type ~ ., data = wine_std[, c(chem.names, "type")])
lda_type

# Predictions and confusion matrix
pred_type <-predict(lda_type)$class
table(Actual=wine$type, Predicted=pred_type)

# Accuracy
cat("Type accuracy:", round(mean(pred_type == wine$type), 4), "\n")





#LDA for quality groups
lda.qual <- lda(quality.group~.,data = wine_std[, c(chem.names, "quality.group")])
lda.qual

pred_qual <- predict(lda.qual)$class

table(Actual = wine$quality.group, Predicted = pred_qual)
mean(pred_qual == wine$quality.group)

####
#chemical profiles (means by type)
aggregate(chem, by = list(Type = wine$type), FUN = mean)

#Means by quality group
aggregate(chem, by = list(Quality = wine$quality.group), FUN = mean)
