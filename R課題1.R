#課題1
#ヒストグラムの作成（データ直接入力）

data<- c(68, 34, 78, 12, 90, 56, 47, 83, 29, 11,
         63, 22, 76, 19, 85, 43, 39, 50, 91, 24,
         72, 40, 88, 26, 97, 35, 61, 49, 82, 13,
         54, 31, 99, 45, 74, 28, 87, 66, 41, 32,
         59, 18, 75, 23, 92, 44, 38, 70, 96, 25,
         57, 14, 80, 37, 89, 60, 42, 33, 84, 21,
         48, 67, 77, 30, 93, 20, 64, 15, 94, 55,
         81, 16, 86, 46, 98, 36, 79, 17, 58, 27,
         73, 53, 62, 19, 95, 12, 65, 71, 52, 20)
par(las=1,xaxs="i",yaxs="i",tcl=0.2)
hist(data,main="",xlab="得点",ylab="度数"
     ,ylim=c(0,12),xaxp=c(5,95,9),
     col="blue",density=10)
box()


#課題2
#ヒストグラムの作成
x <- read.csv("kion.csv",header=T,fileEncoding="cp932")

ylim=c(0,70),xaxp=c(-2,34,9),
xlab="平均気温",ylab="度数",main="",col="black")
box ()

sum(x$越前)
mean(x$越前)
median(x$越前)
var(x$越前)
sd(x$越前)
summary(x$越前)

par (las=1, xaxs="i",yaxs="i", tcl=0.3)
hist(x$越前,density=20,breaks=seq(-4,36,4),
     
     length(x$越前)
     












#課題２
#ヒストグラムの作成
x<-read.csv("kion.csv",header=T,fileEncoding="cp932")


par(las=1,xaxs="i",yaxs="i",tcl=0.3)
hist(x$金沢,density=20,breaks=seq(-4,36,4),
     ylim=c(0,70),xaxp=c(-2,34,9),
     xlab="平均気温",ylab="度数",main="",col="black")
box()

length(x$白山)
sum(x$白山)
mean(x$白山)
median(x$白山)
var(x$白山)
sd(x$白山)
summary(x$白山)



#課題3
#箱ひげ図の作成（総務省よりダウンロード)
par(las=1,xaxs="i",yaxs="i",tcl=0.2)
y<-read.csv("肉.csv",header=T,fileEncoding="cp932")

boxplot(y,col="red",xlab="品目",ylab="金額")

summary(y)
