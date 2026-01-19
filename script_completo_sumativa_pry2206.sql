-- SCRIPT COMPLETO ACTIVIDAD SUMATIVA PRY2206 S2


-- 1. Validación de tabla EMPLEADO
SELECT COUNT(*) FROM EMPLEADO;
SELECT * FROM EMPLEADO FETCH FIRST 5 ROWS ONLY;

-- 2. Creación de la tabla USUARIO_CLAVE
CREATE TABLE USUARIO_CLAVE (
    ID_EMP NUMBER,
    NUMRUN_EMP NUMBER(8),
    DVRUN_EMP VARCHAR2(1),
    NOMBRE_EMPLEADO VARCHAR2(100),
    NOMBRE_USUARIO VARCHAR2(100),
    CLAVE_USUARIO VARCHAR2(100)
);

-- 3. Bloque PL/SQL con uso de %TYPE
TRUNCATE TABLE USUARIO_CLAVE;

BEGIN
  FOR r IN (
    SELECT ID_EMP, NUMRUN_EMP, DVRUN_EMP,
           PNOMBRE_EMP, APPATERNO_EMP,
           CELULAR_EMP, FECHA_NAC
    FROM EMPLEADO
  ) LOOP
    -- Variables con %TYPE
    DECLARE
      v_nombre_usuario  USUARIO_CLAVE.NOMBRE_USUARIO%TYPE;
      v_clave_usuario   USUARIO_CLAVE.CLAVE_USUARIO%TYPE;
    BEGIN
      -- Generar nombre de usuario: inicial + apellido paterno
      v_nombre_usuario := UPPER(SUBSTR(r.PNOMBRE_EMP, 1, 1) || r.APPATERNO_EMP);

      -- Generar clave: año nacimiento + últimos 3 del celular
      v_clave_usuario := TO_CHAR(EXTRACT(YEAR FROM r.FECHA_NAC)) ||
                         SUBSTR(TO_CHAR(r.CELULAR_EMP), -3);

      -- Insertar en tabla
      INSERT INTO USUARIO_CLAVE (
        ID_EMP, NUMRUN_EMP, DVRUN_EMP,
        NOMBRE_EMPLEADO, NOMBRE_USUARIO, CLAVE_USUARIO
      ) VALUES (
        r.ID_EMP, r.NUMRUN_EMP, r.DVRUN_EMP,
        r.PNOMBRE_EMP || ' ' || r.APPATERNO_EMP,
        v_nombre_usuario,
        v_clave_usuario
      );
    END;
  END LOOP;
  COMMIT;
END;
/

-- 4. Validación final
SELECT * FROM USUARIO_CLAVE;
DESC USUARIO_CLAVE;
