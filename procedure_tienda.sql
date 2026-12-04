-- PRACTICA: PROCEDURE DE TIENDA DE MERCANCIA

SELECT current_database();

-- PROCEDIMIENTO CON PARAMETROS DE ENTRADA

CREATE OR REPLACE PROCEDURE almacen.vender_producto(
    IN p_id_producto INT,
    IN p_cantidad INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_existencia INT;

BEGIN

    -- VALIDACION DE LA CANTIDAD QUE SE DESEA VENDER

    IF p_cantidad <= 0 THEN
        RAISE EXCEPTION
        'La cantidad debe ser mayor que cero';
    END IF;


    -- CONSULTAR DISPONIBILIDAD DEL INVENTARIO

    SELECT cantidad
    INTO v_existencia
    FROM almacen.existencias
    WHERE id_producto = p_id_producto
    FOR UPDATE;


    -- COMPROBAR QUE EL PRODUCTO EXISTA

    IF NOT FOUND THEN
        RAISE EXCEPTION
        'El producto no existe en el inventario';
    END IF;


    -- VALIDAR INVENTARIO CONTRA CANTIDAD DE VENTA

    IF v_existencia < p_cantidad THEN
        RAISE EXCEPTION
        'Inventario insuficiente. Disponibles: %, Solicitados: %',
        v_existencia, p_cantidad;
    END IF;


    --ACTUALIZAR EL INVENTARIO

    UPDATE almacen.existencias
    SET cantidad = cantidad - p_cantidad
    WHERE id_producto = p_id_producto;


    --MOSTRAR MENSAJE DE CONFIRMACION

    RAISE NOTICE
    'Venta realizada correctamente. Producto: %, Cantidad vendida: %, Existencia restante: %',
    p_id_producto,
    p_cantidad,
    v_existencia - p_cantidad;

END;
$$;



--  CONSULTAR INVENTARIO ANTES DE LA VENTA


SELECT
    id_producto,
    cantidad,
    stock_minimo
FROM almacen.existencias
ORDER BY id_producto;



-- VENTA 
-- Vender 5 piezas del producto numero 1

CALL almacen.vender_producto(1, 5);


-- 10. CONSULTA EL INVENTARIO DESPUES DE LA VENTA


SELECT
    id_producto,
    cantidad,
    stock_minimo
FROM almacen.existencias
ORDER BY id_producto;






-- RESTAURAR LA CANTIDAD DEL PRODUCTO 1

UPDATE almacen.existencias
SET cantidad = 50
WHERE id_producto = 1;

-- COMPROBAR QUE SE RESTAURO

SELECT *
FROM almacen.existencias
WHERE id_producto = 1;