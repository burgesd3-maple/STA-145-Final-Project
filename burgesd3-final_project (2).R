#load packages
library(readr)
#load data
data<-read.csv("data.csv")
#run checks on data
dim(data)
names(data)
summary(data)
#descriptive statistics table 
sd(data$episodes)
mean(data$episodes)
min(data$episodes)
max(data$episodes)
table(data$age)
#linear regression 
linear_model<-lm(episodes~as.factor(age), data=data)
summary(linear_model)
# Box plot
boxplot(episodes~as.factor(age), data=data) 
