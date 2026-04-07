# Ola Ride Bookings Dashboard & Analysis

## 📌 Project Overview
This project focuses on analyzing ride-booking data from Ola. It involves a robust data analysis pipeline that starts with extracting data via SQL queries, discovering key insights about ride trends, driver performance, and customer behavior, and ultimately visualizing those metrics in an interactive Power BI dashboard.

## 🛠️ Technology Stack
- **SQL (MySQL):** Data extraction, transformation, and aggregating metrics using views and aggregations.
- **Power BI:** Creating an interactive and visually appealing dashboard for business intelligence.
- **Excel/CSV:** Raw data source for the bookings.
- **PowerPoint:** Presentation slides summarizing methodologies and key findings.



## 📊 Key Analysis (SQL Queries)
1. **Successful Bookings:** Filtering and retrieving records of all successful rides.
2. **Vehicle Statistics:** Calculating the average ride distance grouped by vehicle type.
3. **Customer Cancellations:** Analyzing metrics for rides canceled by customers vs. drivers.
4. **Top Customers:** Identifying the top 5 customers with the highest booking volumes.
5. **Driver Ratings:** Finding the maximum and minimum driver ratings for Prime Sedan rides.
6. **Payment Analytics:** Reviewing the distribution of payment methods (e.g., UPI).
7. **Revenue Tracking:** Calculating total booking value for successful rides exclusively.
8. **Incomplete Rides Analysis:** Listing all incomplete rides and identifying key recurring reasons.

## 📸 Dashboard Screenshots


### 1. Overall Dashboard

<img width="1317" height="750" alt="over-all" src="https://github.com/user-attachments/assets/2e7060c1-ac2a-44e7-935d-a973ed4c9de8" />


### 2. Vehicle Type Dashboard
<img width="1333" height="752" alt="vehical-type" src="https://github.com/user-attachments/assets/2f4e2802-4b9b-4030-8924-8aa673439457" />


### 3. Revenue Dashboard
<img width="1330" height="750" alt="revenue" src="https://github.com/user-attachments/assets/593a8ec7-dae2-4962-b8d3-1b6cb61e4b69" />


### 4. Cancellation Dashboard
<img width="1315" height="742" alt="cancelation" src="https://github.com/user-attachments/assets/6c31a984-a0de-4008-bd3a-37733d6eb3f5" />


### 5. Ratings Dashboard
<img width="1330" height="752" alt="ratings" src="https://github.com/user-attachments/assets/a93a7f4a-2a6e-4195-a936-437d8d155d7d" />



## 🚀 How to Use This Project
1. **Explore the Data:** Review `Dataset/Bookings.csv` to understand the raw metrics.
2. **Setup the Database:**
   - Execute the queries in `SQL/ola_sql_query.sql` using a MySQL server instance to recreate the analyzed views.
3. **View the Dashboard:**
   - Open `PowerBI/ola_dashboard.pbix` in Power BI Desktop to interact with the visualizations. (If necessary, you may need to update the data source path in Power BI to point to the `Dataset/Bookings.csv` file).
4. **Presentation:**
   - Open the `.pptx` file in the `Presentation/` folder for an executive summary of the project.
