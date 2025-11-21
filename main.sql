SELECT 
    name,
    description
FROM categories
WHERE parent_category_id IS NULL;


SELECT 
    c1.id AS parent_id,
    c1.name AS parent_name,
    COUNT(c2.id) AS subcategory_count
FROM categories c1
LEFT JOIN categories c2
    ON c1.id = c2.parent_category_id
WHERE c1.parent_category_id IS NULL
GROUP BY c1.id, c1.name;


SELECT *
FROM categories
WHERE created_at > '2024-01-16'
ORDER BY created_at;


SELECT c2.*
FROM categories c1
JOIN categories c2
    ON c1.id = c2.parent_category_id
WHERE c1.name = 'Elektronika';


SELECT 
    id,
    name,
    created_at
FROM categories
WHERE name LIKE '%lar';


SELECT *
FROM categories
ORDER BY created_at
LIMIT 3;

