import pandas as pd
#Read the Dataset

df=pd.read_csv("supermarket.csv",encoding="latin1")

print(df.head())


#Explore the Dataset

print("Info about the data:")
print(df.info())

print("description about the data:")
print(df.describe())

print(df.shape)

print("Columns present in the dataset:")
print(df.columns)

print("datatypes of data:")
print(df.dtypes)

#Missing Values

print("is any there missing values:")
print(df.isnull())

print("Missing values in each columns: ")
print(df.isnull().sum())


print("no. of duplicates:")
print(df.duplicated().sum())

print("removing duplicates:")
df.drop_duplicates(inplace=True)

df["Order Date"] = pd.to_datetime(df["Order Date"])
df["Ship Date"] = pd.to_datetime(df["Ship Date"])

df["Year"] = df["Order Date"].dt.year
df["Month"] = df["Order Date"].dt.month_name()
df["Quarter"] = df["Order Date"].dt.quarter

print("------------------------------------------------")

#Exploratory Data Analysis (EDA)


print("Total sales: ",df["Sales"].sum())

print("Total profit: ",df["Profit"].sum())

print("Category wise sales: ")
print(df.groupby("Category")["Sales"].sum())

print("Category wise Profit: ")
print(df.groupby("Category")["Profit"].sum())

print("Product name wise sales and profit : ")
print(df.groupby("Product Name")[["Sales", "Profit"]].sum())

print("State wise sales and profit : ")
print(df.groupby("State")[["Sales", "Profit"]].sum())

print("Region wise sales and profit : ")
print(df.groupby("Region")[["Sales", "Profit"]].sum())

print("Top ten Customers:")
print(df.groupby("Customer Name")["Sales"].sum().sort_values(ascending=False).head(10))
print("toop 10 products Sold:")
print(df.groupby("Product Name")["Sales"].sum().sort_values(ascending=False).head(10))

print("Monthly Sales:")
print(df.groupby("Month")["Sales"].sum())


print("Yearly Sales:")
print(df.groupby("Year")["Sales"].sum())

print("Average Discount:")
print(df["Discount"].mean())

print("Monthly margin profit:")
print((df["Profit"].sum()/df["Sales"].sum())*100)

df.to_csv("Cleaned supermarket.csv",index=False)
print("Done")