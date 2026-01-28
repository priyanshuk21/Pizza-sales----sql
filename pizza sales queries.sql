-- Q1. Retrieve the total number of orders placed.
select count(order_id) from orders;

-- Q2. Calculate the total revenue generated from pizza sales.
select sum(quantity * price) as "total revenue"
from orderdetails
join pizzas using (pizza_id);

-- Q3. Identify the highest-priced pizza.
select name, price
from pizzas
join pizza_types using (pizza_type_id)
order by price desc
limit 1;

-- Q4. Identify the most common pizza size ordered.
SELECT size, SUM(quantity) AS total_ordered
FROM orderdetails 
JOIN pizzas using (pizza_id)
GROUP BY size
ORDER BY total_ordered DESC
LIMIT 1;

-- Q5. List the top 5 most ordered pizza types along with their quantities.
SELECT 
    name AS pizza_type,
    SUM(quantity) AS total_quantity
FROM orderdetails 
JOIN pizzas using (pizza_id)
JOIN pizza_types using (pizza_type_id)
GROUP BY name
ORDER BY total_quantity DESC
LIMIT 5;

-- Q6. Join the necessary tables to find the total quantity of each pizza category ordered.
select category, sum(quantity) as "totalquantity"
from orderdetails
join pizzas using (pizza_id)
join pizza_types using(pizza_type_id)
group by category
order by totalquantity desc;

-- Q7. Determine the distribution of orders by hour of the day.
SELECT 
    HOUR(order_time) AS order_hour,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_hour;

-- Q8. Join relevant tables to find the category-wise distribution of pizzas.
select category, count(name) from pizza_types
group by category;

-- Q9. Group the orders by date and calculate the average number of pizzas ordered per day.
CREATE VIEW daily_pizza_orders AS
SELECT 
    o.order_date,
    SUM(od.quantity) AS total_pizzas
FROM orders o
JOIN orderdetails od
    ON o.order_id = od.order_id
GROUP BY o.order_date;

CREATE VIEW avg_pizzas_per_day AS
SELECT 
    AVG(total_pizzas) AS avg_pizzas_per_day
FROM daily_pizza_orders;

-- Q10. Determine the top 3 most ordered pizza types based on revenue.
SELECT 
    pt.name AS pizza_type,
    SUM(od.quantity * p.price) AS total_revenue
FROM orderdetails od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_revenue DESC
LIMIT 3;

-- Q11. Calculate the percentage contribution of each pizza type to total revenue.
CREATE VIEW pizza_type_revenue AS
SELECT 
    pt.name AS pizza_type,
    SUM(od.quantity * p.price) AS total_revenue
FROM orderdetails od
JOIN pizzas p
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name;

CREATE VIEW pizza_type_revenue_percentage AS
SELECT
    pizza_type,
    ROUND(
        (total_revenue / (SELECT SUM(total_revenue) FROM pizza_type_revenue)) * 100,
        2
    ) AS revenue_percentage
FROM pizza_type_revenue;









