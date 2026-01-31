library(readr)
library(tidyverse)
library(qtl)

data <- read.csv("ExampleQTLdata.csv")

head(data)
data[1:6,1:6]

dat<- read.cross(format = "csv",file = file.choose(),
           genotypes = c("AA","AB","BB"), na.strings = c("NA"),
           estimate.map = T, convertXdata = T)

summary(dat)

geno.table(dat)

plot(dat)

geno.image(dat)

plotMissing(dat)

rowSums(is.na(data))>50

dat2<- data%>%
  filter(rowSums(is.na(.))< 50)

dat3<- data%>%
  filter(ntyped(data)>50)

dat3<- subset(dat, ind=(ntyped(dat)>50))
ntyped(dat, "mar")



