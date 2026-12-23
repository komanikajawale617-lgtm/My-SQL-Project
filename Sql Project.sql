show databases;                                                                                                                                                                                                                                                                                                                                                                                                                                       
use s2;
show tables;
select * from odi_cricket_data;
set sql_safe_updates = 0;
update odi_cricket_data set strike_rate = substring_index(strike_rate,".",2);
update odi_cricket_data set average = substring_index(average,".",2);
select player_name,team,total_runs,strike_rate from odi_cricket_data where role = 'Batter' order by total_runs desc limit 10;
select player_name , team, total_wickets_taken,total_runs_conceded,total_overs_bowled 
from odi_cricket_data where total_wickets_taken > 0 order by total_wickets_taken desc limit 10;
insert into odi_cricket_data ( player_name,role,total_runs,strike_rate,total_balls_faced,total_wickets_taken,total_runs_conceded,total_overs_bowled,
total_matches_played,matches_played_as_batter,matches_played_as_bowler,matches_won,matches_lost,player_of_match_awards,team,average,percentage )
values ( 'New Player','Batter',5000,85.50,6000,0,0,0,200,200,0,120,80,15,'India',45.5,50.75);
update odi_cricket_data set strike_rate = 90.25 where player_name = 'V.Kohli';
delete from odi_cricket_data where total_matches_played < 50;
update odi_cricket_data set total_runs = total_runs + 75 , total_balls_faced = total_balls_faced + 80 where 
player_name = 'RG Sharma';
update odi_cricket_data set role = 'All-Rounder' where total_runs > 1000 and total_wickets_taken >50;
update odi_cricket_data set strike_rate = null , average = null  where strike_rate < 0 or average <0;
 delete from odi_cricket_data where matches_won = 0;
 update odi_cricket_data set average = 0 where total_matches_played = 0;
 update odi_cricket_data set total_wickets_taken = total_wickets_taken + 5 where role = 'Bowler' and team = 'Australia';
#categorizing players by role
select player_name,role ,
Case
when role = 'Batter' then 'Batsman'
when role = 'Bowler'then'Bowler'
else 'All-Rounder'
End as player_category from odi_cricket_data;
#Classifying players based on runs scored
select player_name , total_runs,
Case
when total_runs >= 1000 then 'Legend'
when total_runs between 5000 and 9999 then 'Great Player'
when total_runs between 1000 and 4999 then 'Average Player'
else 'Newcomer'
End as player_class from odi_cricket_data;
#Evaluating Bowling performance (Wickets_taken)
select player_name , total_wickets_taken ,
Case
when total_wickets_taken >= 300 then 'Elite bowler'
when total_wickets_taken between 100 and 299 then 'Experienced Bowler'
when total_wickets_taken between 50 and 99 then 'Developing Bowler'
else 'Part-Time Bowler'
End as bowling_category from odi_cricket_data;
#Classifying Players by Matches won
select player_name , matches_won,
Case 
when matches_won >= 300 then 'Match Winner'
when matches_won between 200 and 299 then 'Consistent Performer'
when matches_won between 100 and 199 then 'Contributor'
else 'Less Impactful'
End as match_impact from odi_cricket_data;
#Categorizing Player of the match awards
select player_name , player_of_match_awards,
Case
when  player_of_match_awards >= 30 then 'Superstar'
when  player_of_match_awards between 15 and 29 then 'Key Player'
when player_of_match_awards between 5 and 14 then 'Occasional Star'
else 'Rare Winner'
End as award_category from odi_cricket_data;
