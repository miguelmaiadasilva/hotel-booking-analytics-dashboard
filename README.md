# Hotel Booking Analytics Dashboard

## Project Overview

This project analyzes hotel booking data using SQL and Power BI. The goal is to understand booking performance, cancellation risk, revenue patterns, guest segmentation and market behavior.

The project simulates a Business Intelligence workflow, starting with data preparation and validation in SQL, followed by data modeling and dashboard development in Power BI.

## Business Questions

This project focuses on the following business questions:

1. What are the main booking and revenue trends?
2. Which hotel type generates the most bookings?
3. Which factors are associated with higher cancellation rates?
4. Which market segments and countries generate the most revenue?
5. How do guest types differ in booking volume and stay behavior?

## Tools Used

- SQL
- SQLite
- DBeaver
- Power BI
- Power Query
- DAX
- Data Modeling
- GitHub

## Dataset

The dataset contains hotel booking records for City Hotel and Resort Hotel. It includes booking status, lead time, arrival date, customer type, distribution channel, market segment, country, ADR and stay duration.

The original CSV file was imported into SQLite. SQL was used to validate the data, create cleaned analytical views and perform exploratory analysis. The cleaned dataset was then used in Power BI.

## Data Preparation

The data preparation process included:

- Importing the CSV file into SQLite
- Creating SQL views for cleaned analytical data
- Creating calculated fields such as total nights, total guests and estimated revenue
- Removing invalid records such as bookings with zero guests, zero nights or negative ADR
- Exporting the cleaned dataset for Power BI
- Building a star schema model in Power BI

## Data Model

The Power BI model follows a star schema structure, with `FactBookings` as the central fact table and multiple dimension tables used for filtering and analysis.

![Data Model](images/00_data_model_star_schema.png)


### Fact Table

- FactBookings

### Dimension Tables

- DimDate
- DimHotel
- DimCountry
- DimCustomerType
- DimDepositType
- DimDistributionChannel
- DimMarketSegment
- DimMeal
- DimReservedRoomType
- DimAssignedRoomType

## Dashboard Pages

### 1. Executive Overview

Provides a high-level view of bookings, confirmed bookings, cancellation rate, revenue and ADR.

![Executive Overview](images/01_executive_overview.png)

### 2. Cancellation Analysis

Analyzes cancellation risk by lead time, deposit type and distribution channel.

![Cancellation Analysis](images/02_cancellation_analysis.png)

### 3. Revenue Analytics

Analyzes confirmed revenue by month, market segment, ADR and country.

![Revenue Analytics](images/03_revenue_analytics.png)

### 4. Guest Segmentation

Analyzes guest volume, customer type, average stay length and repeated guest rate.

![Guest Segmentation](images/04_guest_segmentation.png)

## Key Insights

- City Hotel generated the highest booking volume but also showed a higher cancellation rate than Resort Hotel.
- Bookings made more than 180 days in advance had the highest cancellation rate.
- Non Refund bookings were strongly associated with cancellations in this dataset.
- Online TA generated the highest confirmed revenue due to strong booking volume.
- Direct bookings showed one of the highest ADR levels.
- Revenue showed clear seasonality, with stronger performance during summer months.
- Transient guests represented the largest share of bookings.
- Repeated guests remained a small portion of total demand.

## Business Recommendations

- Monitor long lead-time bookings more closely due to their higher cancellation risk.
- Review cancellation patterns related to Non Refund bookings and intermediary channels.
- Strengthen direct booking strategies, as Direct bookings show strong ADR performance.
- Use seasonal revenue trends to support pricing and staffing decisions.
- Focus commercial strategies on high-performing source markets and market segments.

## Notes and Limitations

Revenue is estimated using ADR multiplied by total nights for non-cancelled bookings. The dataset does not include actual payment, refund or retained deposit information.

Non Refund does not mean that cancellation is impossible. It means that the booking is non-refundable if cancelled. Therefore, the high cancellation rate for Non Refund bookings should be interpreted as an association in the dataset, not as proof of causality.

The year 2017 appears to be incomplete in the dataset, so year-over-year comparisons involving 2017 should be interpreted with caution.

## Project Structure

```text
hotel-booking-revenue-analytics/
│
├── data/
│   ├── hotel_bookings.csv
│   └── hotel_bookings_analysis.csv
│
├── sql/
│   ├── 01_create_views.sql
│   ├── 02_data_quality.sql
│   └── 03_analysis_queries.sql
│
├── powerbi/
│   └── hotel_booking_analytics_dashboard.pbix
│
├── images/
│   ├── 01_executive_overview.png
│   ├── 02_cancellation_analysis.png
│   ├── 03_revenue_analytics.png
│   └── 04_guest_segmentation.png
│
└── README.md