SELECT pizzeria_name
FROM (
    SELECT pizzeria_name FROM (
        SELECT pz.name AS pizzeria_name
        FROM person_visits pv
        JOIN person p ON pv.person_id = p.id
        JOIN pizzeria pz ON pv.pizzeria_id = pz.id
        WHERE p.gender = 'female'
        EXCEPT ALL
        SELECT pz.name AS pizzeria_name
        FROM person_visits pv
        JOIN person p ON pv.person_id = p.id
        JOIN pizzeria pz ON pv.pizzeria_id = pz.id
        WHERE p.gender = 'male'
    ) AS female_more

    UNION ALL

    SELECT pizzeria_name FROM (
        SELECT pz.name AS pizzeria_name
        FROM person_visits pv
        JOIN person p ON pv.person_id = p.id
        JOIN pizzeria pz ON pv.pizzeria_id = pz.id
        WHERE p.gender = 'male'
        EXCEPT ALL
        SELECT pz.name AS pizzeria_name
        FROM person_visits pv
        JOIN person p ON pv.person_id = p.id
        JOIN pizzeria pz ON pv.pizzeria_id = pz.id
        WHERE p.gender = 'female'
    ) AS male_more
) AS combined
ORDER BY pizzeria_name;