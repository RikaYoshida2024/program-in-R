library(ggplot2)
data(Marriage,package="mosaicData")
ggplot(Marriage, aes(x=race))+geom_bar
ggplot(Marriage,aes(x=race))+geom_bar(fill="red",color="black")+
  labs(x="Race",y="Frequency",title="Participants by race")
ggplot(Marriage,aes(x=race,y=after_stat(count/sum(count))))+geom_bar()+
  scale_y_continuous(labels=scales::percent)
library(dplyr)
plotdata<-Marriage %>%
  count(race)
ggplot(plotdata,
       aes(x=reorder(race,n),y=n))+
  geom_bar(stat="identity")+
  labs(x="Race",
       y="Frequency",
       title="Participant by race")
ggplot(plotdata,
       aes(x=race,y=n))+
  geom_bar(stat="identity")+
  geom_text(aes(label=n),vjust=-0.5)+
  labs(x="Race",
       y="Frequency",
       title="Participants by race")

