  # Supply Chain Analysis 

---

## Table of Contents
- <a href="#business-problem">Business Problem</a>
- <a href="#dataset">Dataset</a>
- <a href="#data-cleaning-preparation">Data Cleaning & Preparation</a>
- <a href="#kpi">Key Performance Indicators</a>
- <a href="#Key-Findings">Key Findings</a>
- <a href="#data-model">Star Scheme</a>
- <a href="#analysis">Analysis</a>
- <a href="#recommendations">Recommendations</a>
- <a href="#author--contact">Author & Contact</a>

---

<h2><a class="anchor" id="business-problem"></a>Business Problem</h2>

The company runs a global e-commerce platform selling products across categories such as sporting 
goods, fitness equipment, outdoor gear, footwear, and apparel. It serves customers across multiple 
countries and regions. \
However, actual delivery times often differ from the promised delivery dates. Frequent delays are 
affecting customer satisfaction, increasing costs, and making it difficult for the company to provide accurate delivery estimates at the time of purchase. <br><br>
**Key Objectives**
- **Review delivery performance:** Understand how well orders are being delivered across 
different regions, product categories, and shipping methods. 
- **Measure financial impact:** Analyse how delivery delays affect order profitability and 
increase overall costs. 
- **Identify key issues:** Find out where delays are happening and what operational factors are 
causing them. 
- **Recommend improvements:** Suggest practical ways to reduce delivery delays, improve 
customer experience, and protect profitability. 

---
<h2><a class="anchor" id="dataset"></a>Dataset</h2>
dataset link - https://www.kaggle.com/datasets/saicharankomati/dataco-supply-chain-dataset 


| | Rows | Columns |
|---|---|---|
| Before Cleaning | 1,80,519 | 53 |
| After Cleaning | 1,72,765 | 25 |


Date Range – January, 2015 – January, 2018. (2018 is an incomplete year) 

---

<h2><a class="anchor" id="data-cleaning-preparation"></a>Data Cleaning & Preparation</h2>

- Removed columns which were not required or were redundant. 25 out of 53 columns were 
selected.
- SQL Server does not accept column names with spaces between them, changed them into snake 
case.
- Removed orders that were cancelled.
- Fixed date columns into date-time format, fixed numeric columns.
- Flagged 2015, 2016, 2017 as full year; 2018 is an incomplete year. 

---

<h2><a class="anchor" id="kpi"></a>Key Performance Indicators</h2>

| Flags | KPI | Definition |
|---|---------|----------------|
| is_on_time | OTD – On Time Delivery | 1 – delivered on time <br> 0 – late delivery |
| is_complete | Order Complete Flag  | 1 – order completed, not cancelled or pending <br> 0 – order not completed yet / cancelled  |
| is_qty_fulfilled | Quantity fulfilled flag | 1 – when qty shipped is equal to qty ordered  |
| is_otif | On Time In Full | 1 – on_time & qty_fulfilled, <br> 0 – both conditions not satisfied |
| is_sla_breach | SLA Breach flag  | 1 – took longer time to ship than scheduled, <br> 0 – delivered on time or in advance  |
| days_variance | Difference between actual shipped date and scheduled date | positive values - if late delivery, <br> negative values - if advance delivery, <br> 0 - if delivered on scheduled date   |
| is_perfect_order | rows with on-time delivery, complete order, no SLA breach, not cancelled  | 1 - perfect <br> 0 - not perfect  |
| Is_Delayed  |  order delayed |  1 - when `days_variance` > 0 <br> 0 - when  `days_variance` = 0  |

<h2><a class="anchor" id="Key-Findings">Key Findings</h2>

| KPIs | Values |
|---|---|
| Total Orders | 62,897 |
| Late Orders | 36,048 |
| OTD % | 42.71% |
| SLA Breach Rate % | 57.29 %  |
| Perfect Order % | 14.64 % |
| Complete Order % | 34.43 % |
| Total Revenue | $35.21M |
| Profit | $7.51M |
| Profit on late orders | $2.15M |

---
<h2><a class="anchor" id="data-model">Star Schema</h2>
  
```
                      dim_date
                         │
dim_customer ──── fact_orders  ──── dim_shipping
                   ______│__________
                  |      |           |
             dim_region  |      dim_product
                         │
                     dim_geography
```


---
<h2><a class="anchor" id="analysis">Analysis</h2> 
  
- OTD Rate at 42.71% - More than half of all orders arrive late. This is not an edge-case problem, it is the default experience for the majority of customers. 
- $2.1M Profit at Risk - Orders that experienced delays collectively generated $2.1M in profit that is under constant pressure from further operational deterioration. 
- More than 50% orders have breached SLA, this suggests that this is not a seasonal problem.  
- Canada leads in OTD rate (48.40%), where Central Africa has least OTD rate (39.85%). Overall OTD rate is still lower for smooth operations and functioning, all the states need to work on lifting their OTD rate.
- Shipping Mode: Standard Class has highest OTD rate (60.23%) whereas First class despite 
being the premium category has 0.0% OTD rate.

### Bottleneck Detection:
  - Bottleneck detection was performed across order regions, customer segment, shipping mode, order status, payment type, department name. <br>
  - Shipping Mode is the primary cause of delayed deliveries, 100% of First Class shippings are facing dalay. This is the most impactful single variable to fix. <br>
  - Central Africa leads with 60% delay delivery rate, but all regions delay rate clustre between 50-60%. This rules out regional logistics failureand confirms company-wide failure.<br>
  - All 3 customer segments face similary delivery delay, Pet Shop department has 61.4% delay rate, but all departments need aurdits as they have marginal difference in delay rate.

### Root Cause Analysis:
  - Central Africa has highest delay rate. Root cause analysis finds out top 10 drivers for late delivery.
     - 1. First Class shipping: 100% delay rate recorded.
       2. Second Class Shipping: 82.8% delay rate.
       3. Order Status - `PAYMENT_REVIEW`, `PENDING`, `PENDING_PAYMENT` records 80.0%, 69.1%, 62.6% delay rate. There is need to investigate for any automation or technical efficicency imporvement scopes.
       4. Payment Type - `TRANSFER`, `PAYMENT` records 65.0% and 63.6% delay rate.
       5. custmer segment - Consumer (62.6%)
       6. department name - Golf (62%)

![Root Cause Analysis](Notebooks/Figures/06_late_delivery_driver.png)     

### Time-Based Analysis:
   - August(58%), September(57.8%) and December(57.7%) recorded highest delay rate. This can be due to holiday surges.
   - Day-of-week variance is minimal, therefore it is not a meaningful lever for operational intervention.

![Trends](Notebooks/Figures/07_timely_delivery_trend.png)

---
<h2><a class="anchor" id="recommendations"></a>Recommendations</h2>

1. First Class Shipping holds significant impact on delivery performance with 0% OTD rate ( 100% 
delay rate). Second Class ranks 2nd worst with only ~20% OTD rate (nearly 80% delay rate). These 
modes operate in complete contradiction to their brand promise. First Class shipping requires 
immediate auditing or a repricing strategy. 
2. Orders in PAYMENT REVIEW status, PENDING PAYMENT status, and PENDING status have 
contributed to delays. The team needs to investigate the need for any automation or technical solutions. 
Introduce automated escalation for stalled payment reviews exceeding 2 hours.  
3. August, September and December are peak delay months. Build pre-season capacity plans including 
temporary logistics partnerships, inventory pre-positioning, and adjusted delivery promise windows. 
4. Standard Class achieves a 39.8% delay rate. Re-evaluate shipping mode assignment logic to default 
eligible orders to Standard Class, particularly in regions and departments with poor premium mode 
performance. 
5. Golf (62%) in Central Africa show significantly elevated delay rates. Conduct a warehouse-level 
audit of stock availability, pick-and-pack times, and carrier assignment for these product categories.

---
<h2><a class="anchor" id="author--contact"></a>Author & Contact</h2>

Author: Sana Perween

Email: [per.sana.21@gmail.com] <br>
LinkedIn: [www.linkedin.com/in/30sana] 
