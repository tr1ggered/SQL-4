SELECT pizzeria_name
FROM (
    SELECT pizzeria_name FROM (
        SELECT pz.name AS pizzeria_name
        FROM person_order po
        JOIN person p ON po.person_id = p.id
        JOIN menu m ON po.menu_id = m.id
        JOIN pizzeria pz ON m.pizzeria_id = pz.id
        WHERE p.gender = 'female'
        EXCEPT
        SELECT pz.name AS pizzeria_name
        FROM person_order po
        JOIN person p ON po.person_id = p.id
        JOIN menu m ON po.menu_id = m.id
        JOIN pizzeria pz ON m.pizzeria_id = pz.id
        WHERE p.gender = 'male'
    ) AS only_female

    UNION

    SELECT pizzeria_name FROM (
        SELECT pz.name AS pizzeria_name
        FROM person_order po
        JOIN person p ON po.person_id = p.id
        JOIN menu m ON po.menu_id = m.id
        JOIN pizzeria pz ON m.pizzeria_id = pz.id
        WHERE p.gender = 'male'
        EXCEPT
        SELECT pz.name AS pizzeria_name
        FROM person_order po
        JOIN person p ON po.person_id = p.id
        JOIN menu m ON po.menu_id = m.id
        JOIN pizzeria pz ON m.pizzeria_id = pz.id
        WHERE p.gender = 'female'
    ) AS only_male
) AS combined
ORDER BY pizzeria_name;