#2項分布の計算
#17回中5回成功する試行を100回行った

#100回中20回成功する確率
dbinom(x=20,size=100,prob=5/17)

#100回中成功が30回以下
pbinom(q=30,size=100,prob=5/17)

#成功する回数が50回以上
1-pbinom(q=50,size=100,prob=5/17)

#成功する確率が20回以上25回以下
pbinom(q=25,size=100,prob=5/17)
-pbinom(q=20,size=100,prob=5/17

        
        
#乱数の発生(２項分布)
par(tcl=0.3,las=1,xaxs="i",yaxs="i")
k<-10000
n<-100
p<-0.3

b<-rbinom(k,n,p) #２項分布
hist(b,main="２項分布",ylab="度数",xlab="回数",
     ylim=c(0,2000))
box()

#正規分布を描く
max=10
min=-10
curve(dnorm(x,0,1),min,max,col="red")
curve(dnorm(x,0,2),min,max,col="blue",add=TRUE)
curve(dnorm(x,0,3),min,max,col="green",add=TRUE)
axis(side=1,tck=1.0,lty=5,lwd=1)
axis(side=2,tck=1.0,lty=5,lwd=1)


#正規分布の計算(標準正規分布)
#積分する方法と関数を用いる方法

integrate(dnorm,0,2)
pnorm(2,0,1)-pnorm(0,0,1)

pnorm(0.83,0,1)-pnorm(-0.16,0,1)

pnorm(80,100,20)-pnorm(60,100,20)

1-pnorm(120,100,20)


#ヒストグラムの作成
z<-read.csv("京都気温.csv",header=T,fileEncoding="cp932")


par(las=1,xaxs="i",yaxs="i",tcl=0.3)
hist(z$term,density=20,breaks=seq(0,36,4),
     prob=TRUE,ylim=c(0,0.05),xaxp=c(2,34,8),
     xlab="平均気温",ylab="確率",main="",col="blue")
box()

mean<-mean(z$term)
sd<-sd(z$term)

curve(dnorm(x,mean,sd),0,36,col="red",add=TRUE)






