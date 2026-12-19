import pandas as pd
import numpy as np
import sqlite3

# Load the Excel-turned-CSV file into a DataFrame called 'df'
df = pd.read_csv('dc_marvel_movie_performance-selected-columns(in).csv', encoding='utf-8-sig')

#Show last 20 rows of df
#print(df.tail(20))

#Convert the date to a YYYY-MM-DD format 
df["U.S. release date"]= pd.to_datetime(df["U.S. release date"], dayfirst=True)

#Show last 20 rows of df
#print(df.tail(20))

#Rename U.S. release date to U.S. Release Date
df.rename(columns={"U.S. release date": "U.S. Release Date"}, inplace=True)
#print(df.tail(20))

#Check object types for columns
print(df.info())

#For non MCU films, change "Phase" value from NA to 0 and change object type to int
df["Phase"] = df["Phase"].fillna(0)
df["Phase"] = df["Phase"].astype(int)
#print(df["Phase"])

#For all the columns with money, we have to convert from object to int to make calculations for inflated money easier
monies = ["Domestic Box Office", "International Box Office", "Worldwide Box Office", "Budget", "Inflation Adjusted Worldwide Box Office",
          "Inflation Adjusted Budget", "2.5 x Unadjusted Budget"]


df[monies] = (df[monies].replace(r'[$,\s]', '', regex=True).apply(pd.to_numeric, errors='coerce'))

#Avoid numbers being printed in scientific notation
pd.set_option("display.float_format", lambda x: f"{x:,.0f}")

print(df[monies].dtypes)

#Applying the math for 2023's CPI-U inflation for all movies due to errors in original Excel sheet
#Using 2023 because the most recent movie not manually added by myself released in February 2024
#Pull release years from the date columns
release_year = df["U.S. Release Date"].dt.year

#Generate a dictionary that maps the release year with it's respective CPI during said year
#Source via https://www.minneapolisfed.org/about-us/monetary-policy/inflation-calculator/consumer-price-index-1913-
cpi_per_year = {
    1978: 65.2,
    1981: 90.9, 
    1983: 99.6,
    1984: 103.9,
    1986: 109.6,
    1987: 113.6,
    1989: 124.0,
    1992: 140.3,
    1993: 144.5,
    1995: 152.4,
    1997: 160.4,
    1998: 163.0,
    2000: 172.2,
    2002: 179.9,
    2003: 184.0, 
    2004: 188.9,
    2005: 195.3,
    2006: 201.6, 
    2007: 207.3,
    2008: 215.3,
    2009: 214.5,
    2010: 218.1,
    2011: 224.9, 
    2012: 229.6, 
    2013: 233.0,
    2014: 236.7, 
    2015: 237.0, 
    2016: 240.0,
    2017: 245.1, 
    2018: 251.1, 
    2019: 255.7, 
    2020: 258.8, 
    2021: 271.0, 
    2022: 292.7, 
    2023: 304.7,
    2024: 313.7, 
    2025: 321.9,
    2026: 333.2
}

#Extract the 2023 CPI value (304.7)
cpi_2023 = cpi_per_year[2023]

#Extract the years from the series and map it to it's respective CPI 
cpi_year = release_year.map(cpi_per_year)

#Calculate the CPI multiplier for each year, which is used to adjust/scale to 2023 money
cpi_multiplier = cpi_2023/cpi_year

#Now begin adjusting for inflation by calculating new and improved values
df["Inflation Adjusted Worldwide Box Office"] = df["Worldwide Box Office"] * cpi_multiplier
print(df["Inflation Adjusted Worldwide Box Office"])

df["Inflation Adjusted Budget"] = df["Budget"] * cpi_multiplier
#print(df["Inflation Adjusted Budget"].head(20))

#Get rid of the "2.5 x Unadjusted Budget" column by replacing it with a "2.5 x Adjusted Budget" column
df.rename(columns={"2.5 x Unadjusted Budget": "2.5 x Adjusted Budget"}, inplace=True)
df["2.5 x Adjusted Budget"] = df["Inflation Adjusted Budget"] * 2.5


#If a movie breaks even (worldwide B.O. > 2.5 * budget), it is financially successful. Else, it's a flop. 
#We will use adjusted values for this 
df["Break Even"] = np.where(df["Inflation Adjusted Worldwide Box Office"] >= df["2.5 x Adjusted Budget"], 'Success', 'Flop')
print(df.tail(50))
print(df.info())

#Some box office and budget columns don't have commas (because they're int64), others do (listed as float64)
#We will change it so it all has commas for cleaner reading
integers_monies = ["Domestic Box Office", "Worldwide Box Office", "Budget"]
df[integers_monies] = df[integers_monies].astype('float64')
print(df[integers_monies])


#Forgot to differentiate between the two "Punisher" movies, so we will rename them by adding the release year to the end of the title
df.loc[(df["Film"] == "The Punisher") & (df["U.S. Release Date"].dt.year == 1989), "Film"] = "The Punisher (1989)"
df.loc[(df["Film"] == "The Punisher") & (df["U.S. Release Date"].dt.year == 2004), "Film"] = "The Punisher (2004)"

#Save cleaned df and export to a CSV file
df.to_csv('superhero_movies_cleaned.csv', index=False)


