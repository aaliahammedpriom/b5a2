--problem 1
insert INTO rangers (name , region) values ('Derek Fox', 'Coastal Plains')

--problem 2
select count(DISTINCT species_id) as  unique_species_count from sightings

--problem 3
select * from sightings WHERE location  ILIKE '%pass%'

--problem 4
select name, count(species_id) as total_sightings from rangers
RIGHT join sightings
on rangers.ranger_id = sightings.ranger_id
GROUP BY name 
ORDER BY name

--problem 5
SELECT common_name FROM species
full JOIN sightings
on species.species_id = sightings.species_id
WHERE sighting_time is null  and sighting_id is NULL

--problem 6
SELECT common_name , sighting_time, name FROM (SELECT * FROM sightings 
JOIN species
on species.species_id = sightings.species_id
ORDER BY sighting_time DESC LIMIT 2) as sightings
JOIN rangers
on rangers.ranger_id = sightings.ranger_id
ORDER BY sighting_time DESC

--problem 7
UPDATE species
set conservation_status = 'Historic'
WHERE extract(YEAR from discovery_date)< 1800

--problem 8
SELECT sighting_id,
  CASE
    WHEN EXTRACT(HOUR FROM sighting_time) < 12 THEN 'Morning'
    WHEN EXTRACT(HOUR FROM sighting_time) > 12 AND EXTRACT(HOUR FROM sighting_time) < 17 THEN 'Afternoon'
    ELSE 'Evening'
  END AS time_of_day
FROM sightings

--problem 9
DELETE from rangers
where ranger_id NOT in (SELECT DISTINCT ranger_id from sightings)