# Superhero Movie Performance (PostgreSQL Portfolio)

An end-to-end PostgreSQL analysis of **124 superhero films** (including manually appended post-2024 releases), evaluating critical reception (Rotten Tomatoes), inflation-adjusted budgets and worldwide box office, franchise/character hit rates, ROI leaderboards, and year-over-year release saturation.

## Methodology & Definitions
* **Break-Even Hurdle:** `2.5x` inflation-adjusted production budget (approximating theatrical/marketing overhead).
* **Net ROI (`studio_net_roi`):** `(Box Office - 2.5 * Budget) / (2.5 * Budget)`.
* **Outlier Cohorts:**
  * *Critic-Proof Hits:* `RT < 60` that still cleared the break-even hurdle.
  * *Critically Acclaimed Flops:* `RT > 75` (corrected from the raw export label) that missed the break-even hurdle.
* **Caveats:** Pre-2000 `LAG()` comparisons span active release years rather than consecutive calendar years; `2020–2021` reflects theatrical distribution disruptions; `1970s` averages are anchored by a single release (*Superman*, 1978).

## Key Takeaways
* **Franchise moat:** MCU titles average **80.4 RT** and a **76.3%** hit rate vs. **54.5 RT** and **48.8%** for non-MCU releases.
* **Phase arc:** Phases 2–3 peaked at **100%** break-even hit rates before Phases 4–5 cooled off (57.1% and 33.3%).
* **Budget & hit rate:** Moving from under $100M (39.1% hit rate) to $300M+ (78.6% hit rate) tracks higher RT averages and steadier break-even odds, though *Joker* still leads all-time ROI.
* **Quality matters financially:** Break-even successes average **76.5 RT** vs. **43.6 RT** for flops; correlation is strongest between the break-even rule and box office (`r = 0.64`), followed by RT vs. box office (`r = 0.54`) and RT vs. ROI (`r = 0.46`).

## Decade Performance
| Decade | Movies | Avg RT Score |
| :--- | :---: | :---: |
| 1970s | 1 | 94.0 |
| 1980s | 8 | 36.0 |
| 1990s | 6 | 47.3 |
| 2000s | 25 | 55.6 |
| 2010s | 48 | 71.2 |
| 2020s | 36 | 63.0 |

## Break-Even vs. Critical Reception
| Break Even | Total Movies | Avg RT Score |
| :--- | :---: | :---: |
| Success | 71 | 76.5 |
| Flop | 53 | 43.6 |

## MCU vs. Non-MCU
| MCU | Movies | Avg RT | Avg Adj. Box Office | Avg Adj. Budget | Successes | Flops | Hit Rate (%) |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Yes (`t`) | 38 | 80.4 | $1,081,610,486 | $246,927,577 | 29 | 9 | 76.3% |
| No (`f`) | 86 | 54.5 | $509,764,584 | $162,996,030 | 42 | 44 | 48.8% |

## MCU Phases
| Phase | Movies | Avg RT | Avg Adj. Box Office | Avg Adj. Budget | Successes | Flops | Hit Rate (%) |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | 6 | 80.2 | $866,974,327 | $229,115,022 | 5 | 1 | 83.3% |
| 2 | 6 | 81.2 | $1,137,007,799 | $235,013,879 | 6 | 0 | 100.0% |
| 3 | 11 | 89.2 | $1,497,761,938 | $258,771,926 | 11 | 0 | 100.0% |
| 4 | 7 | 75.7 | $886,769,897 | $260,094,921 | 4 | 3 | 57.1% |
| 5 | 6 | 66.8 | $597,018,191 | $240,644,280 | 2 | 4 | 33.3% |
| 6 | 2 | 88.0 | $1,406,212,980 | $243,726,609 | 1 | 1 | 50.0% |

## Character Family Breakdown
| Character Family | Movies | Avg RT | Avg Adj. Box Office | Avg Adj. Budget | Successes | Flops | Hit Rate (%) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Shang-Chi | 1 | 92.0 | $485,994,580 | $224,870,849 | 0 | 1 | 0.0% |
| Teen Titans | 1 | 91.0 | $63,573,496 | $12,134,608 | 1 | 0 | 100.0% |
| Black Panther | 2 | 89.5 | $1,266,258,346 | $251,470,778 | 2 | 0 | 100.0% |
| Avengers | 5 | 86.8 | $2,002,078,964 | $320,470,172 | 4 | 1 | 80.0% |
| Guardians of the Galaxy | 3 | 86.3 | $971,622,950 | $239,157,134 | 3 | 0 | 100.0% |
| Spider-Man | 11 | 84.2 | $1,271,196,683 | $231,635,683 | 11 | 0 | 100.0% |
| Iron Man | 3 | 81.7 | $1,096,785,319 | $246,363,672 | 3 | 0 | 100.0% |
| Doctor Strange | 2 | 81.0 | $927,739,464 | $258,027,523 | 2 | 0 | 100.0% |
| Black Widow | 1 | 79.0 | $426,975,385 | $278,277,675 | 0 | 1 | 0.0% |
| Blue Beetle | 1 | 78.0 | $129,288,072 | $120,000,000 | 0 | 1 | 0.0% |
| Birds of Prey | 1 | 78.0 | $241,797,100 | $99,486,669 | 0 | 1 | 0.0% |
| Captain America | 4 | 76.8 | $820,267,300 | $224,072,886 | 3 | 1 | 75.0% |
| Wonder Woman | 2 | 75.5 | $612,006,677 | $210,351,574 | 1 | 1 | 50.0% |
| Thor | 4 | 75.0 | $826,841,094 | $227,389,063 | 4 | 0 | 100.0% |
| Batman | 10 | 73.0 | $737,221,370 | $184,421,051 | 8 | 2 | 80.0% |
| Ant-Man | 3 | 72.0 | $633,105,777 | $187,905,222 | 2 | 1 | 66.7% |
| Captain Marvel | 2 | 70.5 | $777,052,264 | $200,463,942 | 1 | 1 | 50.0% |
| X-Men | 14 | 68.1 | $672,114,007 | $198,621,076 | 9 | 5 | 64.3% |
| Hulk | 2 | 65.0 | $390,449,982 | $219,577,103 | 0 | 2 | 0.0% |
| Watchmen | 1 | 65.0 | $263,338,663 | $184,666,667 | 0 | 1 | 0.0% |
| Flash | 1 | 63.0 | $270,633,313 | $200,000,000 | 0 | 1 | 0.0% |
| Shazam | 3 | 59.0 | $327,164,383 | $150,787,534 | 1 | 2 | 33.3% |
| Suicide Squad | 2 | 58.0 | $570,435,027 | $215,091,309 | 1 | 1 | 50.0% |
| Superman | 8 | 55.1 | $564,103,106 | $193,580,033 | 4 | 4 | 50.0% |
| Aquaman | 2 | 50.5 | $916,098,527 | $199,576,862 | 1 | 1 | 50.0% |
| Eternals | 1 | 47.0 | $452,063,375 | $265,572,472 | 0 | 1 | 0.0% |
| Justice League | 3 | 46.7 | $716,092,940 | $261,345,145 | 1 | 2 | 33.3% |
| Batman Allies & Villains | 4 | 46.3 | $436,127,617 | $111,992,384 | 2 | 2 | 50.0% |
| Blade | 3 | 46.3 | $240,234,495 | $93,475,641 | 2 | 1 | 66.7% |
| Constantine | 1 | 46.0 | $360,218,006 | $156,016,385 | 0 | 1 | 0.0% |
| Swamp Thing | 1 | 44.0 | $675,569 | $7,371,774 | 0 | 1 | 0.0% |
| Fantastic Four | 4 | 40.3 | $418,487,886 | $195,768,460 | 1 | 3 | 25.0% |
| Superman Allies & Villains | 2 | 30.0 | $78,787,722 | $111,675,724 | 0 | 2 | 0.0% |
| Spider-Man Allies and Villains | 6 | 28.3 | $400,397,780 | $104,034,336 | 3 | 3 | 50.0% |
| Punisher | 3 | 27.7 | $58,777,051 | $41,626,094 | 1 | 2 | 33.3% |
| Daredevil | 2 | 27.0 | $192,820,132 | $98,126,675 | 0 | 2 | 0.0% |
| Green Lantern | 1 | 25.0 | $321,365,928 | $270,964,873 | 0 | 1 | 0.0% |
| Ghost Rider | 2 | 23.0 | $256,067,788 | $118,663,857 | 0 | 2 | 0.0% |
| Howard the Duck | 1 | 13.0 | $105,540,668 | $102,864,051 | 0 | 1 | 0.0% |
| Jonah Hex | 1 | 12.0 | $15,232,642 | $65,662,082 | 0 | 1 | 0.0% |

## Correlation Analysis
| RT vs. ROI | RT vs. Box Office | Break-Even vs. Box Office |
| :---: | :---: | :---: |
| 0.46 | 0.54 | 0.64 |

## Budget Tiers
| Budget Range | Movies | Avg RT | Avg Studio Net ROI | Successes | Flops | Hit Rate (%) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Under $100M | 23 | 47.3 | 0.47 | 9 | 14 | 39.1% |
| $100M–$199M | 41 | 58.5 | 0.36 | 23 | 18 | 56.1% |
| $200M–$299M | 46 | 70.5 | 0.40 | 28 | 18 | 60.9% |
| $300M+ | 14 | 72.1 | 0.57 | 11 | 3 | 78.6% |

## Top 10 ROI Films (All-Time)
| Film | Studio Net ROI |
| :--- | :---: |
| Joker | 6.85 |
| Deadpool | 4.40 |
| Batman | 3.70 |
| Spider-Man: Brand New Day | 3.51 |
| Spider-Man: No Way Home | 2.84 |
| Venom | 2.42 |
| Avengers: Endgame | 2.15 |
| Captain Marvel | 1.98 |
| Aquaman | 1.88 |
| Spider-Man: Far From Home | 1.83 |

## Critic-Proof Hits (Top 10 ROI, RT < 60%)
| Film | RT Score | Year | Studio Net ROI |
| :--- | :---: | :---: | :---: |
| Venom | 30 | 2018 | 2.42 |
| Venom: Let There Be Carnage | 57 | 2021 | 0.84 |
| Suicide Squad | 26 | 2016 | 0.71 |
| Venom: The Last Dance | 40 | 2024 | 0.60 |
| The Amazing Spider-Man 2 | 51 | 2014 | 0.42 |
| Batman v Superman: Dawn of Justice | 29 | 2016 | 0.40 |
| Batman Forever | 40 | 1995 | 0.35 |
| Fantastic Four (2005) | 28 | 2005 | 0.33 |
| The Punisher (1989) | 25 | 1989 | 0.33 |
| X-Men: Apocalypse | 47 | 2016 | 0.22 |

## Critically Acclaimed Flops (RT > 75%, Missed Break-Even)
Query was capped at `LIMIT 10`, returning the 9 films that met the criteria.

| Film | RT Score | Year | Studio Net ROI |
| :--- | :---: | :---: | :---: |
| The Suicide Squad | 90 | 2021 | -0.64 |
| Batman: Mask of the Phantasm | 82 | 1993 | -0.58 |
| Blue Beetle | 78 | 2023 | -0.57 |
| Black Widow | 79 | 2021 | -0.39 |
| The Fantastic Four: First Steps | 86 | 2025 | -0.30 |
| Thunderbolts* | 88 | 2025 | -0.15 |
| Shang-Chi and the Legend of the Ten Rings | 92 | 2021 | -0.14 |
| X-Men: First Class | 86 | 2011 | -0.12 |
| Birds of Prey (and the Fantabulous Emancipation of One Harley Quinn) | 78 | 2020 | -0.03 |

## Year-over-Year Saturation (Exported CSV)
Full 38-year `LAG()` output is saved in `yoy_superhero_movie_saturation.csv` 

---

## Power BI Dashboard

Explore the interactive two-page report analyzing 124 superhero films (1978–2025) across box office returns, critical reception, release saturation, and studio performance.

* **Dashboard Previews:** [2-Page PDF Snapshot](superhero-sql-portfolio/power_bi/Superhero_Movie_Performance.pdf) *(public web publishing is restricted by university tenant policy; `.pbix` export available upon request for Windows Power BI Desktop users)*

### Overview & Trends
![Overview and Trends](superhero-sql-portfolio/power_bi/page1_overview.png)

### Studio & Franchise Breakdown
![Studio and Franchise Breakdown](superhero-sql-portfolio/power_bi/page2_breakdown.png)

### Key Insights
* **Strong Film-Level Returns:** Across all 124 films, the average Studio Net ROI is **41.9%** above the `2.5×` adjusted budget break-even threshold *(compared to an unweighted yearly average of 25.9%, as earlier decades with 1–2 releases drag down the annual mean)*.
* **Saturation vs. Volatility:** Annual release volume peaked between 2018 and 2021, while average Studio Net ROI became noticeably more volatile in the post-2020 era.
* **Critical Reception Matters:** Films clearing a 50% Rotten Tomatoes score correlate heavily with profitable runs, though major outliers exist on both sides of the break-even line.
* **Studio & Franchise Concentration:** Warner Bros. and Walt Disney/Buena Vista account for the bulk of total releases, with break-even rates varying significantly across distributors and top character families.

