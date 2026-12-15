# Why Are We Losing Customers?
## E-commerce Customer Churn & Retention Analysis

An end-to-end data analytics project focused on analysing customer purchasing behaviour, identifying inactive customers, understanding retention patterns and developing data-driven strategies to encourage repeat purchases.

**Tools & Technologies:** Python | Pandas | NumPy | MySQL | Power BI


## 2. Dataset Overview

This project uses the **UCI Online Retail Dataset**, which contains historical transactional data from a UK-based online retail business.

The dataset provides information about customer purchases, products, invoice dates, quantities, prices and customer locations.

### Dataset Details

| Attribute | Details |
|---|---|
| Dataset Name | UCI Online Retail |
| Original Records | 541,909 |
| Total Columns | 8 |
| Records After Cleaning | 392,692 |
| Unique Customers | 4,338 |
| Time Period | December 2010 – December 2011 |

### Dataset Columns

| Column | Description |
|---|---|
| InvoiceNo | Unique invoice number |
| StockCode | Product identification code |
| Description | Product description |
| Quantity | Number of products purchased |
| InvoiceDate | Date and time of transaction |
| UnitPrice | Price per product |
| CustomerID | Customer identification number |
| Country | Customer's country |

### Why This Dataset?

The dataset contains historical customer transaction records, making it suitable for analysing purchasing behaviour, calculating customer-level metrics, identifying inactive customers and understanding customer retention patterns.

## 3. Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| Python | Data cleaning, exploration and customer analysis |
| Pandas | Data manipulation, filtering, grouping and aggregation |
| NumPy | Numerical operations and calculations |
| MySQL | SQL queries, customer segmentation and data analysis |
| Power BI | Interactive dashboard development and data visualisation |

### Libraries Used

- **Pandas:** Used for handling missing values, removing duplicates, filtering transactions and preparing the dataset.
- **NumPy:** Used to support numerical operations and calculations.

### Technical Skills Demonstrated

- Data cleaning and preprocessing
- Exploratory Data Analysis (EDA)
- SQL querying and aggregation
- Customer segmentation
- RFM analysis
- Business insights and data-driven recommendations

## 4. Data Cleaning & Preparation

The original dataset contained 541,909 transaction records. Before performing customer analysis, the data was cleaned and prepared using Python and Pandas.

### Data Cleaning Steps

1. **Duplicate Removal:** Removed 5,268 duplicate records to avoid double-counting transactions.

2. **Missing Customer IDs:** Identified transactions with missing CustomerID values. These records were excluded from customer-level analysis because individual customers could not be identified.

3. **Invalid Transactions:** Filtered out transactions with zero or negative quantities and non-positive unit prices from the cleaned analysis dataset.

4. **Revenue Calculation:** Created a new `Revenue` column by multiplying Quantity by UnitPrice.

   `Revenue = Quantity × UnitPrice`

5. **Data Validation:** Checked the cleaned dataset and calculated key metrics to ensure the data was ready for further analysis.

### Final Dataset

| Metric | Value |
|---|---:|
| Original Records | 541,909 |
| Duplicate Records Removed | 5,268 |
| Final Analysis Records | 392,692 |
| Unique Customers | 4,338 |
| Total Revenue | £8.89 Million |

The cleaned dataset was then used for exploratory data analysis, customer segmentation and churn analysis.

**Note:** Negative-quantity transactions can represent cancellations or returns. They were excluded from this positive-sales analysis rather than treated as ordinary purchases.

### Dataset Access

The original dataset is available from the [UCI Machine Learning Repository – Online Retail](https://archive.ics.uci.edu/dataset/352/online+retail).

Due to file-size limitations, the processed analysis dataset (`online_retail_analysis.csv`) is not included in this GitHub repository.

To reproduce the analysis:
1. Download the original Online Retail dataset from UCI.
2. Run the Jupyter Notebook in the `notebooks/` folder.
3. Follow the data cleaning and preparation steps to generate the processed dataset.
4. Use the resulting CSV for SQL analysis and Power BI.

## 5. Analysis Methodology

The project uses customer-level analysis to understand purchasing behaviour, measure inactivity and identify customer segments that may require retention efforts.

### 5.1 RFM Analysis

RFM analysis was used to evaluate customers based on three metrics:

| Metric | Meaning | Purpose |
|---|---|---|
| Recency | Number of days since the customer's last purchase | Measures how recently a customer purchased |
| Frequency | Number of unique invoices placed by a customer | Measures how often a customer purchased |
| Monetary | Total revenue generated by a customer | Measures the customer's historical spending |

### 5.2 Customer Inactivity Definition

The dataset does not contain an existing churn label. Therefore, an operational inactivity definition was created.

Customers with no purchase for more than **150 days** were classified as inactive.

The threshold was selected based on the purchase-gap distribution, where the 95th percentile was approximately 146 days.

**Important:** Inactivity is used as a proxy for potential churn. It does not confirm that a customer has permanently left the business.

### 5.3 Customer Segmentation

Customers were analysed across different groups:

- **One-time buyers:** Customers who made only one purchase.
- **Repeat buyers:** Customers who made two or more purchases.
- **Inactive customers:** Customers whose last purchase was more than 150 days ago.
- **High-value customers:** Customers whose total historical revenue was above the 90th percentile revenue threshold.

### 5.4 Comparative Analysis

The analysis compared customer groups using:

- Purchase frequency
- Historical revenue contribution
- Recency of last purchase
- Inactivity rates

This helped identify customer segments with higher inactivity and opportunities to improve repeat purchasing behaviour.

## 6. Key Findings

The analysis identified several patterns in customer purchasing behaviour and inactivity.

### 6.1 Overall Customer Inactivity

- Total customers analysed: **4,338**
- Active customers: **3,304**
- Inactive customers: **1,034**
- Customer inactivity rate: **23.84%**

Approximately 1 in 4 customers had not made a purchase in more than 150 days.

### 6.2 One-Time Buyers Represent the Biggest Opportunity

- One-time buyers: **1,493**
- Inactive one-time buyers: **696**
- Inactivity rate among one-time buyers: **46.62%**
- One-time inactive buyers represented **67.31% of all inactive customers**.

This suggests that encouraging customers to make a second purchase is an important retention opportunity.

### 6.3 Purchase Frequency and Inactivity

Customers with fewer purchases generally showed higher inactivity rates.

| Purchase Frequency | Inactivity Rate |
|---|---:|
| 1 purchase | 46.62% |
| 2 purchases | 25.63% |
| 3 purchases | 13.58% |
| 4 purchases | 6.70% |
| 5+ purchases | 2.60% |

The pattern suggests that customers who purchase more frequently tend to have lower inactivity rates.

### 6.4 Active vs Inactive Customers

| Metric | Active Customers | Inactive Customers |
|---|---:|---:|
| Average Purchase Frequency | 3 | 1 |
| Average Historical Revenue | £913.44 | £309.44 |
| Median Recency (Days) | 30 | 246 |

Inactive customers generally had fewer purchases and lower historical revenue than active customers.

### 6.5 High-Value Customer Segment

- High-value customers identified: **434**
- Inactive high-value customers: **13**
- Inactivity rate: **3.0%**

High-value customers showed a relatively low inactivity rate. Therefore, the main retention opportunity appears to be earlier in the customer lifecycle rather than exclusively among high-value customers.

### Key Takeaway

The biggest retention opportunity lies in improving the transition from first-time buyer to repeat buyer. One-time customers account for the majority of inactive customers, making early customer engagement an important area for further investigation.

## 7. Business Recommendations

Based on the analysis, two major customer retention opportunities were identified.

### 7.1 Convert First-Time Buyers into Repeat Customers

Since one-time buyers account for 67.31% of all inactive customers, improving the first-to-second purchase conversion should be a priority.

**Recommended Actions:**
- Send personalized product recommendations after a customer's first purchase.
- Introduce follow-up communication to encourage another purchase.
- Recommend complementary products based on previous purchases.
- Test limited-time incentives to encourage repeat buying.
- Monitor customers who have not returned within their expected purchase cycle.

### 7.2 Re-engage Inactive Repeat Customers

Repeat customers who become inactive may still represent an opportunity to recover historical customer relationships.

**Recommended Actions:**
- Identify customers whose purchasing activity has started slowing down.
- Send personalized win-back campaigns before they cross the 150-day inactivity threshold.
- Recommend products based on their previous purchase history.
- Prioritize customers with meaningful historical revenue.

### 7.3 Monitor Customer Retention Metrics

Businesses should regularly monitor:

- Customer inactivity rate
- First-to-second purchase conversion rate
- Repeat purchase rate
- Average purchase frequency
- Customer recency
- Revenue generated by customer segments

### 7.4 Validate Recommendations Through Testing

These recommendations are proposed strategies, not proven solutions. Businesses should test different campaigns and incentives, then compare customer responses and repeat purchase rates.

Additional CRM, campaign engagement and website interaction data would help evaluate these strategies more effectively.

## Power BI Dashboard

The interactive Power BI dashboard provides an overview of customer behaviour, inactivity patterns, revenue contribution, and retention opportunities.

### Dashboard Preview

![Customer Churn & Retention Dashboard](customer_churn_dashboard.png)

### Dashboard Highlights

- **Customer Overview:** Total customers, revenue, average order value, and inactivity rate.
- **Customer Segmentation:** Analysis of one-time buyers, repeat buyers, and frequent customers.
- **Inactivity Analysis:** Comparison of inactivity rates across purchase segments.
- **Revenue Analysis:** Historical revenue contribution by customer status and purchase segment.
- **Top Customers:** Identification of the top 10 customers by historical revenue.
- **Interactive Filters:** Customer status and country slicers for exploring the data.

## 8. Conclusion

This project analysed historical e-commerce transactions to understand customer purchasing behaviour and identify opportunities to improve customer retention.

The analysis found that approximately **23.84% of customers** were inactive based on the 150-day inactivity definition.

The most significant finding was that one-time buyers represented **67.31% of all inactive customers**. This highlights the importance of encouraging first-time customers to make repeat purchases.

The project recommends focusing on early customer engagement, personalized recommendations and targeted win-back strategies for inactive repeat buyers.

By combining Python-based analysis, SQL querying and business-focused recommendations, this project demonstrates how transactional data can support customer retention decisions.

## 9. Project Limitations

- The dataset contains historical transactions and does not include browsing behaviour, abandoned carts or marketing campaign interactions.
- The 150-day inactivity threshold is an analytical definition, not confirmation of permanent customer churn.
- The dataset covers a limited historical period from December 2010 to December 2011.
- The analysis identifies associations between purchasing behaviour and inactivity but does not establish causation.
- The proposed retention strategies require further testing using customer engagement and campaign performance data.

## 10. Future Scope

- Explore predictive churn modelling using machine learning.
- Evaluate retention campaigns through A/B testing.
- Integrate CRM and marketing campaign engagement data.
- Analyse customer purchase patterns over longer periods.
- Develop automated customer retention monitoring.

