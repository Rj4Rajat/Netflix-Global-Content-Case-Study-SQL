Use [Netflix DB Project 3]
ALTER TABLE dbo.Netflix_titles
ADD date_added_clean DATE;

UPDATE dbo.Netflix_titles
SET date_added_clean = TRY_CONVERT(DATE, [date_added]);

Select top 1 * from netflix_titles

EXEC sp_help 'netflix_titles';

--Q.1 Count the number of movies vs TV shows.

select type as TYPE, count(type)  as Total_Count from netflix_titles
group by type
order by  Total_Count desc

--Q.2 Find the most recieved rating for movies and TV shows 

select * from (
Select type, rating, count(rating) as Ratingcount,
Rank() over ( Partition by type order by count(rating) desc) as ranking 
from netflix_titles
group by type, rating) as T1
where ranking = 1

--Q.3 List all movies released in last year--

Select title as Movies from netflix_titles
where type like 'movie' and release_year = (
Select top 1 release_year from netflix_titles
order by release_year desc)


--Q.4 List all shows added in last 2 years-- 

Select title as shows,type,  year(date_added_clean) as Since
from netflix_titles
where year(date_added_clean) >= ( select max(year(date_added_clean)) - 1 from netflix_titles)
and type like'%show%'
order by Since

-- Q.5 List the top 5 countries with the most content on netflix --

Select top 5 count(show_id) as content_available , country
from netflix_titles
group by country
order by content_available desc --> since we got null vlaue, we have to filter using where clause

Select top 5 count(show_id) as content_available, country
from netflix_titles
where country is not null
group by country
order by content_available desc
-->----> Since there are multple countries ins a single column, the above queries will result pseudo results
-->---> thus we need to apply string_split(To seprate after ',') and cross apply( To get seprate rows)

SELECT TOP 5
    TRIM(s.value) AS country,
    COUNT(*) AS content_available
FROM netflix_titles n
CROSS APPLY STRING_SPLIT(n.country, ',') s
WHERE n.country IS NOT NULL
GROUP BY TRIM(s.value)
ORDER BY content_available DESC

1. FROM
      ↓
2. Take netflix_titles
      ↓
3. CROSS APPLY
      ↓
4. STRING_SPLIT(n.country, ',')
      ↓
5. Separate multiple countries
      ↓
6. WHERE
      ↓
7. Remove rows where country is NULL
      ↓
8. GROUP BY TRIM(s.value)
      ↓
9. TRIM removes extra spaces
      ↓
10. Put cleaned countries into groups
      ↓
11. COUNT(*)
      ↓
12. Count content in each country
      ↓
13. ORDER BY content_available DESC
      ↓
14. Highest counts first
      ↓
15. SELECT TOP 5
      ↓
16. Show the first 5 results


--Q.6 Identify the longest diuration movie or tv show--
Select type, title, duration from netflix_titles
where duration = (select max(duration) from netflix_titles)
order by duration desc


--Q.7 Find content added in last 5 years--
Select title , year(date_added_clean) As Since_on_Netflix 
from netflix_titles
where YEAR(date_added_clean) >= (select max(YEAR(date_added_clean)) - 4 from netflix_titles)
order by Since_on_Netflix desc
 
 
--Q.8 Find all the movies/TV shows by Director 'Rajiv'--
 Select title, type, director ,release_year from netflix_titles
 where director like '%Rajiv%'
 order by release_year desc , title



--Q.9 List all the TV shows with more than 5 seasons--
Select title, duration, try_cast(REPLACE(duration, ' Seasons', '') as int) as Seasons from netflix_titles n
where type like '%show%' and
try_cast(REPLACE(duration, ' Seasons', '') as int) > 5
order by Seasons desc

--Q.10 Count the number of content items in each genre(listed in)--
select count(show_id) as Content_enlisted, trim(s.value) as Genre from netflix_titles n
cross apply string_split(n.listed_in, ',') s 
group by trim(s.value)

Select top 1 * from netflix_titles
--Q.11 Find top 5 years with the max no. of content released(added to netflix) in india, comparing it with the average as  numerically and as percentage .
WITH yearly_content AS
(
    SELECT
        YEAR(date_added_clean) AS Year,
        COUNT(show_id) AS Content_Count
    FROM netflix_titles
    WHERE country LIKE '%India%'
      AND date_added_clean IS NOT NULL
    GROUP BY YEAR(date_added_clean)
),
avg_content AS
(
    SELECT
        AVG(CAST(Content_Count AS DECIMAL(10,2))) AS Average_Content
    FROM yearly_content
)
SELECT TOP 5
    y.Year,
    y.Content_Count,
    ROUND(a.Average_Content, 2) AS Average_Content,
    ROUND(y.Content_Count - a.Average_Content, 2) AS Difference_From_Average,
    ROUND(
        ((y.Content_Count - a.Average_Content) / a.Average_Content) * 100,
        2
    ) AS Percentage_Difference
FROM yearly_content y
CROSS JOIN avg_content a
ORDER BY y.Content_Count DESC;

---Alternate method with Roundoff to whole number----

With yearly_content as 
(
Select YEAR(date_added_clean) as SinceAvailable, count(show_id) as Content  from netflix_titles
where country like '%india%' and year(date_added_clean) is not null
group by year(date_added_clean)
),

AverageContent as 
( select round(avg(content),0 ) as Avg_Content_count from yearly_content )

Select top 5 y.Content, y.SinceAvailable, a.Avg_Content_count,
y.Content - a.Avg_Content_count as Count_Differ, (y.Content - a.Avg_Content_count) *100 / a.Avg_Content_count as Percent_Differ
from yearly_content y cross join averagecontent a 
order by Count_Differ desc

--Q.12 List all movies that are Documentries--
Select title as Title , release_year as Release_Year from netflix_titles
where type like '%movie%' and listed_in like '%docu%'
order by Release_Year desc

--Q.13 List all the content with no directors mentiuoned --
Select title, type from netflix_titles
where director is null

--Q. 14 List all the movies where any khan actor appears in last years--
Select title, type, cast, year(date_added_clean) As Year from netflix_titles n
where n.cast like '%khan%' and year(date_added_clean) >=  (Select max(year(date_added_clean)) -10 from netflix_titles)


--Q.15 Find top 10 actors who appeared in most number of movies released in india.--


With trimmed_table as (
Select title, trim(s. value) as Actors, country as Country from netflix_titles n
cross apply string_split(n.cast, ',') s
where n.country like '%india%' and country is not null
)
select top 10 count(title) In_Movies, Actors from trimmed_table
group by Actors 
order by In_Movies desc

--Q.16 Categorise and calculate the no. of content in the netflix. Categorise as bad if theere is mention of kill or violence in it. --
With Categorical_Table as 
(
Select *,
case
when
    description like '%kill%' or
    description like '%violen%' then 'Bad Content'
    else 'Good Content'
end Category
from netflix_titles
)

Select count(*) as Total_Content , category from Categorical_Table
group by category
