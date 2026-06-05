CREATE DATABASE instagram_db;
USE instagram_db;
CREATE TABLE instagram_posts (
  post_id FLOAT,
  description TEXT NOT NULL,
  duration_secs INT NOT NULL,
  publish_time VARCHAR(50) NOT NULL,
  permalink VARCHAR(255) NOT NULL,
  post_type VARCHAR(50) NOT NULL,
  data_comment TEXT NULL,
  date VARCHAR(30) NOT NULL,
  impressions INT NOT NULL,
  reach INT NOT NULL,
  likes INT NOT NULL,
  shares INT NOT NULL,
  follows  VARCHAR(50),
  comments INT NOT NULL,
  saves INT NOT NULL,
  plays  VARCHAR(50)
);
SHOW VARIABLES LIKE 'secure_file_priv';
SET sql_mode = '';
LOAD DATA INFILE "C://ProgramData//MySQL//MySQL Server 8.2//Uploads//Instagram-Data.csv"
INTO TABLE instagram_posts
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
  post_id ,
  description,
  duration_secs ,
  publish_time ,
  permalink ,
  post_type ,
  data_comment,
  date,
  impressions,
  reach ,
  likes ,
  shares,
  follows,
  comments ,
  saves,
  plays 
);
-- What does the dataset look like, and what columns are available?
-- How many posts are there, and what are the average impressions, maximum likes, and minimum likes?
-- Which columns have missing values, and how many rows are affected?
-- What is the frequency distribution of post types, and which performs best in terms of engagement?
-- What is the ratio of likes and saves to impressions for each post? do to al impressions and likes vary by date, and which days perform best?
-- Are
-- there any posts with impressions significantly


SELECT COUNT(*) FROM instagram_posts;  --
-- what columns are available?
SELECT COUNT(*)  AS "Numbers Of Columns"
FROM information_schema.columns 
WHERE table_name = 'instagram_posts';  

-- How many posts are there
SELECT COUNT(distinct(post_id)) AS "Post"FROM instagram_posts;
 -- what are the average impressions, maximum likes, and minimum likes? 
SELECT avg(impressions ) as "Average Impression",max(likes)AS  "Maximum Likes",min(likes) AS "Minimum Likes" FROM instagram_posts;