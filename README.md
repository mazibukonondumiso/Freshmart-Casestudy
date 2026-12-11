# FreshMart Retail Data Analytics Project

# 1.Project Overview

The FreshMart Data Analytics project focuses on analysing retail transaction data to understand sales performance, customer purchasing behaviour, store performance and factors that may influence business performance.

The project uses a processed retail dataset containing **64,330 transactions recorded between January and December 2025**, across 42 stores in three provinces in South Africa: Gauteng, Western Cape and KwaZulu-Natal.

The main objective of this project is to transform raw retail data into meaningful insights that can help FreshMart understand its business performance, identify trends and make informed, data-driven decisions.

The analysis focuses on:
- Overall sales and revenue performance.
- Customer purchasing behaviour and loyalty membership.
- Monthly and seasonal sales trends.
- Store and provincial performance.
- Payment method preferences.
- Basket size and purchasing patterns.
- The potential impact of nearby competitors and stockout days.

# 2.Methodology

The project followed a structured data analytics process to prepare, organise and analyse the FreshMart dataset.

# 2.1 Data Preparation and Cleaning

The dataset was prepared to ensure that the information was suitable for analysis.

The preparation process included:
- Reviewing the dataset and its 25 columns.
- Checking for missing and null values.
- Reviewing transaction IDs to identify duplicate records.
- Standardising customer information, with unavailable customer IDs represented as "Unknown".
- Ensuring that transaction dates and numerical fields were suitable for analysis.
- Reviewing sales values, item quantities and average prices.

# 2.2 Data Transformation

Additional columns were used to make the dataset easier to analyse and support different business questions.

These included:
- Transaction year and month.
- Month name, quarter and half-year.
- Basket value categories (Small Basket, Medium Basket and Large Basket).
- Item count categories.
- Weekday and weekend classification.
- Competitor period classification.
- Stockout status.

# 2.3 Data Analysis

The prepared dataset was analysed using SQL in Databricks to identify patterns and trends.

The analysis focused on:
- Calculating total revenue and transaction volumes.
- Comparing monthly sales performance.
- Analysing average basket values.
- Comparing loyalty and non-loyalty transactions.
- Evaluating performance across provinces and stores.
- Identifying preferred payment methods.
- Investigating competitor periods and stockout days.

The results were used to develop business insights and recommendations.

# 3. Summary of Key Findings

The analysis produced the following key findings:

# 3.1 Overall Sales Performance

- Total transactions: 64,330
- Total revenue: R17,696,114.00
- Average basket value: R275.08
- Total items purchased: 865,115
- Number of stores:42

FreshMart generated approximately R17.7 million in revenue during the 2025 reporting period.

# 3.2 Monthly Sales Trends

January recorded the highest monthly revenue at approximately R1.55 million.

November recorded the highest transaction volume, with 5,829 transactions.

The average basket value declined from R299.82 in January to R248.56 in December. This indicates a downward trend in the average amount spent per transaction throughout the year.

# 3.3 Provincial Performance

Gauteng generated the highest revenue, followed by Western Cape and KwaZulu-Natal.

- Gauteng: R8,435,837.16
- Western Cape: R5,830,774.67
- KwaZulu-Natal: R3,429,502.17

Gauteng contributed the largest share of FreshMart's total revenue.

# 3.4 Customer Loyalty

The dataset recorded 28,656 loyalty transactions and 35,674 non-loyalty transactions.

Loyalty transactions had a higher average basket value of R294.12 compared with R259.79 for non-loyalty transactions.

This suggests that loyalty members spent more per transaction on average.

# 3.5 Payment Methods

Card payments were the most frequently used payment method, accounting for 32,306 transactions.

Cash payments accounted for 19,754 transactions, while mobile payments accounted for 12,270 transactions.

This indicates that card payments were the most popular payment option among FreshMart customers.

# 3.6 Basket Size

Large baskets represented the highest number of transactions, with 29,920 transactions.

Medium baskets accounted for 17,848 transactions, while small baskets accounted for 16,562 transactions.

Large baskets also contributed the greatest revenue.

# 3.7 Competitor and Stockout Analysis

The dataset recorded 6,339 transactions on or after a competitor opening date, with an average basket value of R225.09.

Transactions recorded before a competitor opened had an average basket value of R285.58.

There were also 606 transactions classified as stockout days, with an average basket value of R232.24, compared with R275.49 on days without a recorded stockout.

These findings highlight areas that may require further investigation. However, the differences alone do not establish that competitors or stockouts caused the changes in basket value.

# 4. Recommendations

Based on the findings, the following recommendations are proposed:

# 4.1 Strengthen Customer Loyalty Programmes

FreshMart should continue improving its loyalty programme by introducing targeted promotions, customer rewards and special discounts to encourage more customers to become loyalty members.

# 4.2 Improve Sales Performance

FreshMart should investigate the decline in average basket value throughout the year and introduce promotional campaigns, product bundles and seasonal offers to encourage customers to spend more per transaction.

# 4.3 Focus on Provincial Performance

Although Gauteng generated the highest revenue, FreshMart should continue monitoring performance across all three provinces and identify opportunities to improve sales in KwaZulu-Natal and Western Cape.

# 4.4 Improve Stock Availability

FreshMart should strengthen inventory monitoring and stock management to reduce stockout occurrences and ensure that popular products remain available to customers.

# 4.5 Monitor Competitor Activity

FreshMart should continuously monitor competitor activity, especially in areas where new competitors have entered the market. The business should investigate changes in customer purchasing behaviour and introduce suitable competitive strategies.

# 4.6 Maintain Convenient Payment Options

Since card payments recorded the highest transaction volume, FreshMart should ensure that card payment facilities remain reliable while continuing to support cash and mobile payment options.

# Conclusion

The FreshMart Data Analytics project demonstrates how data analytics can be used to understand retail business performance and support informed decision-making.

Through data preparation, transformation and SQL analysis, the project identified important trends in revenue, customer loyalty, purchasing behaviour, provincial performance, payment preferences and stock availability.

The findings provide FreshMart with opportunities to improve customer retention, strengthen sales strategies, manage inventory and monitor competitive market conditions.

Overall, the project demonstrates the value of transforming retail data into meaningful business insights using data analytics.
