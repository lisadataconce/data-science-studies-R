library(tidyverse)
data("murders")

murders %>%
  ggplot(aes(population, total, label = abb, color = .region)) +
  geom_label()

colnames(murders)
library(tidyverse)
library(dslabs)

data(murders)

murders %>% 
  as_tibble() %>%
  ggplot(aes(x = population, y = total, label = abb, color = region)) +
  geom_label()

library(tidyverse)
library(tidyverse)
library(dslabs)
data(murders)

murders %>%
  ggplot(aes(population, total, label=abb, color=region)) +
  geom_label()

library(dslabs)
data("murders")
class(murders)
str(murders)
head(murders)

murders$population

names(murders)

pop <- murders$population
length((pop))


a <- 1
a

murders$state
class(murders$state)

class(murders$region)
levels(murders$region)

codes <- c(380,124,818)

country <- c("italy", "canada", "egypt")

codes <- c(italy=380, canada=124, egypt=818)
codes
class(codes)

names(codes) <- country
codes

seq(1.10)
codes [2]
codes [3]

x <- c(1,"canada",3)
x
class(x)

x <- 1:5
y <- as.character(x)
y
as.numeric(y)

x <- c("1","b", "3")
as.numeric(x)
library(dslabs)
data(murders)

sort(murders$total)

murders$state[1:10]
murders$abb[1:10]

index <- order(murders$total)
murders$abb[index]

murders$state[index]

max(murders$total)
i_max <- which.max(murders$total)
i_max
murders$state [i_max]

rank [murders$state]

murders$state[which.max(murders$population)]
max(murders$population)

murder_rate <- murders$total/murders$population*100000

murders$state[order(murder_rate, decreasing = TRUE)]

index <- murder_rate < 0.71
index <- murder_rate <= 0.71
index

murders$state [index]
sum(index)

west <- murders$region == "West"
safe <- murder_rate <= 1
index <- safe & west
murders$state[index]

 population_in_millions <- murders$population/10^6
total_gun_murders <- murders$total 
plot(population_in_millions, total_gun_murders)

hist(murders$rate)

str(murders)
class(murders$rate)

murders$rate <- murders$total / murders$population * 100000
hist(murders$rate)

murders$state [which.max(murders$rate)]

boxplot(rate~region, data = murders)

library(dplyr)
murders <- mutate(murders, rate=total/population*100000)
head(murders)
filter(murders, rate <= 0.71)
new_table <- select(murders, state, region, rate)
filter(new_table, rate <= 0.71)
 murders %>% select(state, region, rate) %>% filter(rate <= 0.71)
 
 library(tidyverse)
library(dslabs) 
data(murders) 

murders <- mutate(murders, rate = total / population * 10^5)

s <- murders %>%
  filter(region == "West") %>%
  summarize(minimum = min(rate),
            median = median(rate),
            maximum = max(rate))
s

library(tidyverse)
library(dslabs)
data(murders)

murders <- mutate(murders, rate = total / population * 10^5)

s <- murders %>%
  filter(region == "West") %>%
  summarize(minimum = min(rate),
            median = median(rate),
            maximum = max(rate))
s

s$median
s$maximum

mean(murders$rate)
us_murders_rate <- murders %>%
  summarize(rate = sum(total) / sum(population) * 10^5)
us_murders_rate
murders %>%
  filter(region == "West") %>%
  summarize(range = quantile(rate, c(0, 0.5, 1)))

my_quantile <- function(x){
  r <- quantile(x, c(0, 0.5, 1))
  data.frame(minimum = r[1], median = r[2], maximum = r[3])
}

murders %>%
  filter(region == "West") %>%
  summarize (my_quantile(rate))

class(us_murders_rate)

us_murders_rate %>% pull(rate)

class(us_murders_rate)
us_murders_rate <- murders %>%
  summarize(rate = sum(total) / sum(population) * 10^5) %>%
  pull (rate)
us_murders_rate
class(us_murders_rate)

murders %>% group_by(region)

murders %>%
  group_by(region) %>%
  summarize(median = median(rate))

murders %>% arrange(population) %>% head()
murders %>% arrange(rate) %>% head()
murders %>% arrange(desc(rate)) %>% head()
murders %>% arrange(region, rate) %>% head()
murders %>% top_n(10, rate)

murders %>% arrange(desc(rate)) %>% top_n(10)

library(tidyverse)
library(data.table)

murders <- setDT(murders)
murders[, c("state", "region")] |> head()

murders[, .(state, region)] |> head()
murders <- mutate(murders, rate = total / population * 100000)

head(murders)
murders[, ":="(rate = total / population * 100000, rank = rank(population))]

murders [order(population)] |> head()
murders[order(population, decreasing = TRUE)]
murders[order(region, rate)]
data(dslabs)


library(tidyverse)
library(dplyr)
library(data.table)
library(dslabs)
data("murders")
murders <- setDT (murders)
murders[, rate := total / population * 100000]
murders[order(population)] |> head()
murders[order(population, decreasing = TRUE)]
murders[order(region, rate)]

murders %>% group_by(region)
murders %>% group_by(region)
gapminder

as_tibble(gapminder)
class(murders[,1])
class(as_tibble(murders)$state)
murders$State
as_tibble(murders)$State
which(murders$state == "Massachusetts")
match(c("Massachusetts"), murders$state)
which(muders$state = "Massachusetts")
filter(murders, region == "Northeast")
murders %>% filter(region == "Northeast")
murders %>% select(region == "Northeast")
murders %>% filter(murders, region == "Northeast")
select(murders, region == "Northeast")
filter(murders, region == "Northeast")
ind %in% murders$state
!ind %in% murders$state
 library(dslabs)
data(murders)
murder_rate <- murders$total/murders$population*100000

ind <- which.min(murder_rate)
if(murder_rate[ind] < 0.5){
  print(murders$state[ind])
} else{
  print("No state has murder rate that low")
}
