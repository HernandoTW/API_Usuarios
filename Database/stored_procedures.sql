-- Stored Procedure para crear usuario
CREATE OR REPLACE FUNCTION sp_create_user(
    p_name VARCHAR(200),
    p_phone VARCHAR(20),
    p_address TEXT,
    p_country_id INTEGER,
    p_department_id INTEGER,
    p_municipality_id INTEGER
)
RETURNS TABLE(
    user_id INTEGER,
    user_name VARCHAR(200),
    user_phone VARCHAR(20),
    user_address TEXT
) AS $$
BEGIN
    RETURN QUERY
    INSERT INTO users (name, phone, address, country_id, department_id, municipality_id)
    VALUES (p_name, p_phone, p_address, p_country_id, p_department_id, p_municipality_id)
    RETURNING id, name, phone, address;
END;
$$ LANGUAGE plpgsql;

-- Stored Procedure para obtener usuario por ID
CREATE OR REPLACE FUNCTION sp_get_user_by_id(p_user_id INTEGER)
RETURNS TABLE(
    id INTEGER,
    name VARCHAR(200),
    phone VARCHAR(20),
    address TEXT,
    country_id INTEGER,
    department_id INTEGER,
    municipality_id INTEGER,
    created_at TIMESTAMP
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        u.id,
        u.name,
        u.phone,
        u.address,
        u.country_id,
        u.department_id,
        u.municipality_id,
        u.created_at
    FROM users u
    WHERE u.id = p_user_id;
END;
$$ LANGUAGE plpgsql;

-- Stored Procedure para obtener todos los usuarios
CREATE OR REPLACE FUNCTION sp_get_all_users()
RETURNS TABLE(
    id INTEGER,
    name VARCHAR(200),
    phone VARCHAR(20),
    address TEXT,
    country_name VARCHAR(100),
    department_name VARCHAR(100),
    municipality_name VARCHAR(100),
    created_at TIMESTAMP
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        u.id,
        u.name,
        u.phone,
        u.address,
        c.name as country_name,
        d.name as department_name,
        m.name as municipality_name,
        u.created_at
    FROM users u
    INNER JOIN countries c ON u.country_id = c.id
    INNER JOIN departments d ON u.department_id = d.id
    INNER JOIN municipalities m ON u.municipality_id = m.id
    ORDER BY u.created_at DESC;
END;
$$ LANGUAGE plpgsql;

-- Stored Procedure para validar existencia de parámetros
CREATE OR REPLACE FUNCTION sp_validate_location_params(
    p_country_id INTEGER,
    p_department_id INTEGER,
    p_municipality_id INTEGER
)
RETURNS BOOLEAN AS $$
DECLARE
    valid_country BOOLEAN;
    valid_department BOOLEAN;
    valid_municipality BOOLEAN;
BEGIN
    -- Validar país
    SELECT EXISTS(SELECT 1 FROM countries WHERE id = p_country_id) INTO valid_country;
    
    -- Validar departamento
    SELECT EXISTS(SELECT 1 FROM departments WHERE id = p_department_id AND country_id = p_country_id) INTO valid_department;
    
    -- Validar municipio
    SELECT EXISTS(SELECT 1 FROM municipalities WHERE id = p_municipality_id AND department_id = p_department_id) INTO valid_municipality;
    
    RETURN valid_country AND valid_department AND valid_municipality;
END;
$$ LANGUAGE plpgsql;