# E-commerce Sales Data Analysis

## Overview
An end-to-end data analysis project exploring transactional data from a UK-based online retailer.
The project covers data cleaning, SQL-based analysis, and visualization using Python.

## Tech Stack
- Python (pandas, numpy, matplotlib, seaborn)
- SQLite (SQL queries via sqlite3)
- Jupyter Notebook

## Dataset
Source: [UCI Machine Learning Repository — Online Retail Dataset](https://archive.ics.uci.edu/dataset/352/online+retail)
- ~541,909 transactions from Dec 2010 to Dec 2011
- Columns: InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country

## Project Structure
```
ecommerce-analysis/
├── data/                  # Raw dataset
├── db/                    # SQLite database
├── notebooks/             # Analysis notebook
├── outputs/charts/        # Generated visualizations
├── sql/                   # Reference SQL queries
├── requirements.txt
└── README.md
```

## Data Cleaning
- Removed cancelled orders (InvoiceNo starting with 'C')
- Removed rows with missing CustomerID
- Removed non-positive quantities and prices
- Added a `TotalPrice` column (Quantity × UnitPrice)
- Cleaned dataset: 397,884 rows (from original 541,909)

## Key Insights
- **Revenue trend:** Sales rose steadily through the year, peaking around September–November, likely tied to holiday season buying.
- **Top market:** The United Kingdom dominates revenue (~£7.3M), followed by the Netherlands and EIRE.
- **Best-selling product:** "PAPER CRAFT, LITTLE BIRDIE" led with over 80,000 units sold.
- **Top customer:** Customer #14646 contributed the highest total spend at over £280,000.

## How to Run
1. Clone/download this project
2. Install dependencies: `pip install -r requirements.txt`
3. Open `notebooks/analysis.ipynb` in VS Code or Jupyter
4. Run all cells in order

## Author
Nithis Raj