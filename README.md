# IPL Data Analysis (2008-2026)

Analysis of IPL match and ball-by-ball data from 2008 to 2026 using Python, SQL, and Power BI.

## Files
- `ipl_data_cleaning.ipynb` - data cleaning and exploratory analysis
- `ipl_analysis.sql` - SQL queries on team wins, venues, and player stats
- `IPL REPORT.pbit` - 3-page Power BI template (Tournament Overview, Batting & Phase, Bowling & Dismissals)
- `final_ipl_matches.csv` - cleaned match dataset
- `final_ipl_deliveries.csv` - cleaned ball-by-ball dataset
- `eda_team_wins.png`, `eda_top_players.png`, `eda_toss_decision.png` - charts from the notebook

## Key Findings
- Across **1,243 matches**, average 1st innings score rose from **161.0** (2008) to **193.0** (2026).
- Chasing win rate is **54.2%**; **Sawai Mansingh Stadium** leads venues at **64.7%** (min 25 matches).
- **Mumbai Indians** lead match wins (**155**), ahead of **CSK** (**148**) and **RCB** (**143**).
- Run rate climbs from **6.1** in Over 1 to **10.8** in Over 20; **V Kohli** leads runs (**9,336**) and **AB de Villiers** leads death-over strike rate (**215.5**, min 300 balls).
- **14,674** total wickets fell (`caught` accounts for **9,310**), peaking in Over 20 (**1,462**). **YS Chahal** leads bowler wickets (**233**).

## Note
- Open `IPL REPORT.pbit` in Power BI Desktop and point it to the two CSV files in this folder to load the report.
- Strike rate, run rate, economy, and dot ball % use all delivery rows in the cleaned CSV (wides and no-balls are not split separately), so rates differ slightly from official broadcast stats.

## Tools
Python, SQL, Power BI Desktop (DAX)
