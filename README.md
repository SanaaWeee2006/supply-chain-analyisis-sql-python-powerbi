  # Supply Chain Analysis 

---

## Table of Contents
- <a href="#business-problem">Business Problem</a>
- <a href="#dataset">Dataset</a>
- <a href="#data-cleaning-preparation">Data Cleaning & Preparation</a>
- <a href="#kpi">Key Performance Indicators</a>
- <a href="#analysis">Analysis</a>
- <a href="#final-recommendations">Final Recommendations</a>
- <a href="#author--contact">Author & Contact</a>

---

<h2><a class="anchor" id="overview"></a>Overview</h2>
This project analyzes the delivery operations of a global e-commerce company managing end-to-end order fulfillment across multiple regions. The analysis covers 172,765 orders spanning January 2015 through January 2018, focusing on identifying root causes of chronic late deliveries, quantifying their financial impact, and establishing a data-driven framework for improvement.

<h2><a class="anchor" id="business-problem"></a>Business Problem</h2>

The company operates a global e-commerce platform selling products across categories including sporting goods, fitness equipment, outdoor gear, footwear, and apparel across multiple international regions. Actual shipping times frequently deviate from scheduled delivery windows, creating eroded customer trust, reduced order profitability, and an inability to make reliable commitments to buyers at point of purchase.

---
<h2><a class="anchor" id="dataset"></a>Dataset</h2>
dataset link - https://www.kaggle.com/datasets/saicharankomati/dataco-supply-chain-dataset 

Total Rows –  1,80,519 

Total Columns – 53 

Total Order IDs – 1,72,765 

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
| Profit at Risk | $2.15M |

---

<h2><a class="anchor" id="analysis">Analysis</h2> 
  
- OTD Rate at 42.71% - More than half of all orders arrive late. This is not an edge-case problem, it is the default experience for the majority of customers. 
- $2.1M Profit at Risk - Orders that experienced delays collectively generated $2.1M in profit that is under constant pressure from further operational deterioration. 
- More than 50% orders have breached SLA, this suggests that this is not a seasonal problem.  
- Canada leads in OTD rate (48.40%), where Central Africa has least OTD rate (39.85%). Overall OTD rate is still lower for smooth operations and functioning, all the states need to work on lifting their OTD rate.  

---
<h2><a class="anchor" id="strategic-recommendations"></a>Strategic Recommendations</h2>

- Immediately Audit First Class & Second-Class Shipping Capacity
- Deploy the Predictive Alert System
- Resolve Payment Processing Bottlenecks
- Develop Seasonal Surge Capacity Plans
- Default to Standard Class for Eligible Orders
- Investigate High-Delay Departments in Africa

- This analysis has surfaced a clear and urgent picture: a global e-commerce operation where the majority of orders (54.71%) fail to meet their promised delivery windows, costing $2.1M in at-risk profit and undermining customer trust at scale.

---
<h2><a class="anchor" id="author--contact"></a>Author & Contact</h2>

Author: Sana Perween

Email: [per.sana.21@gmail.com] <br>
LinkedIn: [www.linkedin.com/in/30sana] 
