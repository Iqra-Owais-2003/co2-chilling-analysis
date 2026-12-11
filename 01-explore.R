library(tidyverse)

head(CO2)

ggplot(CO2, aes(x = conc, y = uptake, colour = Treatment)) + geom_point()

glimpse(CO2)
summary(CO2)
count(CO2, Type, Treatment)

ggplot(CO2, aes(x = conc, y = uptake, colour = Treatment)) + 
  geom_point() +
  facet_wrap(~ Type)

CO2 |>
  filter(conc == 1000) |>
  group_by(Type, Treatment) |>
  summarise(mean_uptake = mean(uptake), .groups = "drop")


ggplot(CO2, aes(x = Treatment, y = uptake, fill = Treatment)) +
  geom_boxplot() +
  facet_wrap(~ Type)


d1000 <- CO2 |>
  filter(conc == 1000)

# ANOVA: uptake explained by Type and Treatment at conc = 1000

model <- aov(uptake ~ Type * Treatment, data = d1000)
summary(model)

TukeyHSD(model, "Type:Treatment")


ggplot(CO2, aes(x = conc, y = uptake, colour = Treatment)) +
  geom_point(size = 2) +
  stat_summary(fun = mean, geom = "line") +
  facet_wrap(~ Type) +
  labs(
    title = "Chilling reduces CO2 uptake in Mississippi plants",
    x = "CO2 concentration (mL/L)",
    y = "CO2 uptake (µmol/m²/s)",
    ) +
  theme_minimal()


ggsave("fig1.png", width = 7, height = 5, dpi = 300)

getwd()

fig1 <- ggplot(CO2, aes(x = conc, y = uptake, colour = Treatment)) +
  geom_point(size = 2.5, alpha = 0.5) +
  stat_summary(fun = mean, geom = "line", linewidth = 1.2) +
  stat_summary(fun = mean, geom = "point", size = 3.5) +
  facet_wrap(~ Type) +
  scale_colour_manual(values = c("nonchilled" = "#D55E00",
                                 "chilled" = "#0072B2")) +
  labs(
    title = "Chilling reduces CO2 uptake in Mississippi plants",
    subtitle = "Quebec plants were largely unaffected",
    x = "CO2 concentration (mL/L)",
    y = "CO2 uptake (µmol/m²/s)",
    colour = "Treatment"
  ) +
  theme_classic(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold"),
    strip.background = element_text(face = "bold", size = 14),
    legend.position = "bottom",
    panel.grid.major.y = element_line(colour = "grey90")
  ) 
fig1

ggsave("fig1.png", plot = fig1, width = 8, height = 5, dpi = 300)
  getwd()
  
  
fig2 <- ggplot(d1000, aes(x = Treatment, y = uptake, fill = Treatment)) +
  geom_boxplot(alpha = 0.5, outlier.shape = NA) +
  geom_jitter(aes(colour = Treatment), width = 0.1, size = 3) +
  facet_wrap(~Type) +
  scale_fill_manual(values = c("nonchilled" = "#D55E00",
                               "chilled" = "#0072B2")) +
  scale_colour_manual(values = c("nonchilled" = "#D55E00",
                                 "chilled" = "#0072B2")) +
  labs(
    x = "Treatment",
    y = "CO2 uptake (µmol/m²/s)"
  ) +
  theme_classic(base_size = 14) +
  theme(
    strip.background = element_blank(),
    strip.text = element_text(face = "bold"),
    legend.position = "none"
  )
fig2
  
  
fig2 <- ggplot(d1000, aes(x = Type, y = uptake, fill = Treatment, colour = Treatment)) +
  geom_boxplot(alpha = 0.35, width = 0.45, outlier.shape = NA,
               colour = "grey30", position = position_dodge(width = 0.7)) +
  geom_point(size = 3,
             position = position_jitterdodge(jitter.width = 0.06, dodge.width = 0.7)) +
  annotate("segment", x = c(0.825, 1.825), xend = c(1.175, 2.175), y = 48, yend = 48) +
  annotate("text", x = c(1, 2), y = 50,
           label = c("p = 0.82 (n.s.)", "p = 0.006"), size = 4.5) +
  scale_fill_manual(values = c("nonchilled" = "#D55E00", "chilled" = "#0072B2")) +
  scale_colour_manual(values = c("nonchilled" = "#D55E00", "chilled" = "#0072B2")) +
  scale_y_continuous(limits = c(10, 52), breaks = seq(10, 50, 10)) +
  labs(x = "Plant origin", y = "CO2 uptake (µmol/m²/s)") +
  theme_classic(base_size = 14) +
  theme(legend.position = "bottom")

fig2  
  
  
ggsave("figure2.png", plot = fig2, width = 7, height = 5, dpi = 300)
  


install.packages("patchwork")
library(patchwork)

fig_combined <- fig1 + fig2 + plot_annotation(tag_levels = "a")
fig_combined


install.packages("ggplot2")

library(tidyverse)
library(patchwork)


fig_combined <- fig1 + fig2 + plot_annotation(tag_levels = "a")
fig_combined


library(tidyverse)
library(patchwork)
packageVersion("ggplot2")

?CO2