USE zomato_PRJ;

SELECT * FROM zomato_cleaned ;

alter table zomato_cleaned
rename column retuarant to restaurants;

SELECT * FROM zomato_cleaned ;

select retuarant, avg(votes) 
from zomato_cleaned
group by retuarant;

------------------------------------------------------------------------------------------------------

# @1 What is the otal revenue,count distinct restaurant and Average review_rating 

select 
count(distinct(restaurants)),
sum(cost_value) AS total_revenue,
round(Avg(rating_review),2) AS avgerage_rating
from zomato_cleaned;

#Q2 what is the top 5 restaurants revenue
select restaurants,
sum(cost_value) as total_revenue
from zomato_cleaned
group by restaurants
order by total_revenue desc
limit 5;

#Q3 Find the count of distinct restaurants who take online order and online booking 
select count(distinct restaurants)
from zomato_cleaned
where online_order = 'yes' and book_table ='yes';

#Q4what are the top 5 restaurant who provide online service and make best revenue 

select restaurants,
sum(cost_value) AS total_revenue
from zomato_cleaned
where online_order = 'yes'
group by restaurants
order by total_revenue desc 
limit 5; 

#Q5 which restaurants is best in location wise according to rating

select restaurants,
location,
rating_review
from zomato_cleaned
order by rating_review desc
limit 5;

#Q6 which restauranrs provide best revenue by providing online service and delivery type

select distinct restaurants,
location,
sum(cost_value) AS total_revenue
from zomato_cleaned
where online_order = 'yes' and type = 'Delivery'
group by restaurants,location
order by total_revenue desc
limit 5;
