x<-c(74,67,62,62,50,76,54,55,66,82)
y<-c(67,78,82,79,78,95,64,72,81,83,64,65)

#優位水準:0.05,受有度:20, 左側検定
#棄却域
qt(0.05,20)

#不偏分散
var(x)
var(y)

#検定
t.test(x,y,conf.level=0.95,var.equal=T,paired=F)

#データの読み込み
kion<-read.csv("kion.csv",header=T,fileEncoding="cp932")
kion2020<-kion$X2020年1月
kion2021<-kion$X2021年1月

#ヒストグラムの作成
par(tcl=0.3,las=1,xaxs="i",yaxs="i")
hist(kion2020,breaks=seq(0,16,1),col="#0000ff3F",xlab="気温",ylab="日数",main="")
hist(kion2021,breaks=seq(0,16,1),col="#FF00003F",add=T)
axis(side=1,tck=1.0,lty=3,lwd=1)
axis(side=2,tck=1.0,lty="dotted",lwd=1)

qt(0.025,60)
qt(0.025,60,lower.tail=F)

var(kion2020)
var(kion2021)

t.test(kion2020,kion2021,conf.level=0.95,var.equal=T,paired=F)