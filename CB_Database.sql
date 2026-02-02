select * from customer_shopping_behavior 


-- Total Revenue Generated from All Customer Purchases
select sum(Purchase_Amount_USD) as total_revenue
from customer_shopping_behavior

--Revenue by Gender
select Gender, sum(Purchase_Amount_USD) as total_revenue
from customer_shopping_behavior
group by Gender

select * from customer_shopping_behavior 

--High-Spending Discount Users
select Customer_ID, Purchase_Amount_USD
from customer_shopping_behavior
where Discount_Applied = 'Yes' 


--Top 5 Products by Rating
select * from customer_shopping_behavior 

select Top 5
	Item_Purchased, avg(Review_Rating) as Average_Product_R
from customer_shopping_behavior
group by Item_Purchased
order by Average_Product_R DESC


-- Shipping Type Comparison
select * from customer_shopping_behavior

select Shipping_Type,
Round(AVG(Purchase_Amount_USD),2) As Purchase_Amount
from customer_shopping_behavior
where Shipping_Type in ('Standard', 'Express')
group by Shipping_Type


select * from customer_shopping_behavior
--Subscribers vs. Non-Subscribers

select Subscription_Status,
count(Customer_id) as total_customers,
round(Avg(Purchase_Amount_USD), 2) as avg_spend,
ROUND(SUM(Purchase_Amount_USD), 2) as Total_rev
from customer_shopping_behavior
group by Subscription_Status
order by Total_rev, avg_spend DESC


--Discount-Dependent Products 
select * from customer_shopping_behavior

select Item_Purchased, 
	count(*) as Total_Purchases,
	SUM(Case
		when [Discount_Applied] = 'Yes' Then 1
		else 0
		end) as Discounted_Purchases,
	ROUND(
		100.0 * SUM(Case
			when [Discount_Applied] = 'Yes' Then 1
			else 0 
		end)/ count(*),
		2
		) AS Discount_Percentage
from customer_shopping_behavior
GROUP BY Item_Purchased
ORDER BY Discount_Percentage DESC

--Customer Segmentation
select * from customer_shopping_behavior

Select Customer_Segment, count(*) as Customer_Count
	from(
	select Customer_ID,
		case 
			when [Previous_Purchases] = 0 then 'New'
			when [Previous_Purchases] between 1 and 5 then 'Returning'
			else 'Loyal'
		end as Customer_Segment
from customer_shopping_behavior
) segemented_customers
group by Customer_Segment
order by Customer_Count DESC 

-- Top 3 Products per Category
select * from customer_shopping_behavior
select Top 3
	Category, Item_Purchased, Count(Purchase_Amount_USD) as Total_PA
from customer_shopping_behavior 
group by Category, Item_Purchased

select 
	Category, Item_Purchased, Total_PA 
		From (
			select
			Category,
			Item_Purchased,
			Count(Purchase_Amount_USD) as Total_PA, 
			RANK() Over (PARTITION BY Category
			Order by Count(Purchase_Amount_USD) DESC) as rank_in_category
from customer_shopping_behavior 
group by Category, Item_Purchased
) ranked_products
WHERE rank_in_category <= 3;


SELECT
    Category,
    Item_Purchased,
    Total_PA
FROM (
    SELECT
        Category,
        Item_Purchased,
        COUNT(Purchase_Amount_USD) AS Total_PA,
        ROW_NUMBER() OVER (
            PARTITION BY Category
            ORDER BY COUNT(Purchase_Amount_USD) DESC
        ) AS rn
    FROM customer_shopping_behavior
    GROUP BY Category, Item_Purchased
) ranked_products
WHERE rn <= 3
ORDER BY Category, Total_PA DESC;



--Repeat Buyers & Subscriptions
select * from customer_shopping_behavior

select Subscription_Status, Previous_Purchases,
	count(customer_id) as Repeat_buyers
from customer_shopping_behavior 
where Previous_Purchases > 5
group by Subscription_Status, Previous_Purchases


--Revenue by Age Group
select * from customer_shopping_behavior 

select Age, SUM(Purchase_Amount_USD) as Revenue
from customer_shopping_behavior
group by Age
order by Revenue DESC




select * from customer_shopping_behavior 

-- Average Purchase Amount by Product Category
select Category, AVG(Purchase_Amount_USD) as Avg_purchase_amount
from customer_shopping_behavior
group by Category
order by Avg_purchase_amount DESC

select * from customer_shopping_behavior 

-- Purchase Count Distribution by Gender
select Gender, count(*) as total_purchase
from customer_shopping_behavior
group by Gender
order by total_purchase DESC


select * from customer_shopping_behavior 

-- Subscription vs Non-Subscription Customer Analysis
select Subscription_Status,
	count(*) as customer_count
from customer_shopping_behavior
group by Subscription_Status


select * from customer_shopping_behavior 

-- Top 5 Revenue-Generating Locations
select Top 5
	Location,
	SUM(Purchase_Amount_USD) as Total_rev
from customer_shopping_behavior
group by Location
order by Total_rev DESC


select * from customer_shopping_behavior 


-- Impact of Discounts on Average Purchase Value
select Discount_Applied, AVG(Purchase_Amount_USD) as Avg_Purchase_Value
from customer_shopping_behavior
group by Discount_Applied
order by Avg_Purchase_Value DESC

select * from customer_shopping_behavior 


-- Most Frequently Purchased Items
select Item_Purchased,
	count(*) as Purchased_count
from customer_shopping_behavior
group by Item_Purchased
order by count(*) DESC

select * from customer_shopping_behavior 

-- Average Customer Review Rating by Shipping Type
select Shipping_Type, AVG(Review_Rating) as Avg_Cus_Review_Rating
from customer_shopping_behavior
group by Shipping_Type
order by Avg_Cus_Review_Rating DESC


select * from customer_shopping_behavior 

-- Identification of High-Frequency Customers
select Customer_ID, Previous_Purchases, Frequency_of_Purchases
from customer_shopping_behavior
where Previous_Purchases > 10


select * from customer_shopping_behavior 

-- Promo Code Usage and Its Effect on Purchase Amount
select Promo_Code_Used, SUM(Purchase_Amount_USD) as Total_Orders
from customer_shopping_behavior
group by Promo_Code_Used
order by Total_Orders DESC

