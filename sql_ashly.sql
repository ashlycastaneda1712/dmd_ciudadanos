/*	1.Mostrar los datos de todas las regiones.*/
SELECT
	*
FROM regiones;

/*2.Obtener los datos de todos los municipios.*/
SELECT 
	*
FROM municipios;

/*3. Mostrar todos los municipios ordenados por código de departamento.*/
SELECT 
	*
FROM municipios
ORDER BY cod_depto ASC;

/*4. Listar los datos de todos los departamentos que pertenecen a la región con código 6*/
SELECT
	*
FROM departamentos 
WHERE cod_region = 6;

/*5. Seleccionar a los ciudadanos que pertenecen al municipio con código 901, Los datos a mostrar
son DPI, nombre, apellido, dirección y teléfono móvil.*/
SELECT
	cod_muni, dpi, CONCAT(apellido, ', ', nombre) AS nombre_completo, direccion, tel_movil
FROM ciudadanos
WHERE cod_muni = 901;

/*6. Mostrar todos los datos de los ciudadanos que tiene el apellido Pérez.*/
SELECT 
	*
FROM ciudadanos
WHERE apellido LIKE '%Perez%'
	OR apellido LIKE '%Pérez%';
	
/*7. Listar a todos los departamentos ordenados por código de región.*/
SELECT
	*
FROM departamentos
ORDER BY cod_region ASC;

/*8. Mostrar los datos de todos los ciudadanos que pertenecen al municipio con código 101,
ordenar los datos por código de municipio y apellido.*/
SELECT
	*
FROM ciudadanos
WHERE cod_muni = 101
ORDER BY cod_muni, apellido ASC;

/*9. Obtener todos los municipios que finalizan con la letra z.*/
SELECT
	*
FROM municipios
WHERE nombre_municipio LIKE '%z';

/*10. Mostrar dpi, nombre completo (concatenar nombre y apellido) y teléfono móvil de los
ciudadanos del municipio con código 101, ordenar los datos por apellido de forma
descendente.*/
SELECT
	dpi, CONCAT(nombre, ', ', apellido) AS nombre_completo, tel_movil
FROM ciudadanos 
WHERE cod_muni = 101
ORDER BY apellido DESC;

/*11. Mostrar todos los ciudadanos que poseen nivel académico 3 y pertenecen al municipio 102,
ordenar los datos por código de municipio y apellido.*/
SELECT
	*
FROM ciudadanos
WHERE cod_nivel_acad = 3 AND cod_muni = 102
ORDER BY cod_muni, apellido;

/*12. Agregar un nuevo Ciudadano*/
INSERT INTO ciudadanos (
   dpi, apellido, nombre, direccion, tel_casa, 
   tel_movil, email, fechanac, 
   cod_nivel_acad, cod_muni, contra
) 
VALUES (
   '2283761300101', 'Zoila Nue', 'Vaciuda Dana', '1 calle 1-11 zona 1', '23234545', 
   '56567878', 'zoilavd@mail.com', '1995-01-01', 
   5, 101, '123456'
);

/*13. Agregar una nueva región*/
INSERT INTO regiones (cod_region, nombre, descripcion) 
VALUES (99, 'Región Inventada', 'Descripción de la región de prueba');

SELECT
*
FROM regiones;

/*14. Agregar un nuevo departamento para la región inventada.*/
INSERT INTO departamentos (cod_depto, nombre_depto, cod_region) 
VALUES (88, 'Departamento Ficticio', 99);

SELECT
*
FROM departamentos;

/*15. Agregar un nuevo municipio en el departamento creado en el inciso anterior.*/
INSERT INTO municipios (cod_muni, nombre_municipio, cod_depto) 
VALUES (3000, 'Municipio Nuevo', 88);

SELECT
* 
FROM municipios;

/*16. Agregar un nuevo nivel académico*/
INSERT INTO nivelesacademicos (cod_nivel_acad, nombre, descripcion) 
VALUES (9, 'Postgrado', 'Estudios universitarios de especialización (inventado)');

SELECT
*
FROM nivelesacademicos;

/*17. Agregar nombre, teléfono de casa, teléfono móvil, código de nivel académico, código de
municipio y dpi para un ciudadano*/
INSERT INTO ciudadanos (
   nombre, tel_casa, tel_movil, 
   cod_nivel_acad, cod_muni, dpi, contra
) 
VALUES (
   'Carlos López', 24401122, 44332211, 
   5, 101, 5000000000000, 'clave987'
);

SELECT
*
FROM ciudadanos;

/*18. Cambiar la dirección y el teléfono para el ciudadano con el DPI 2283761300101*/
UPDATE ciudadanos
SET direccion ='7ma. calle 7-77 zona 7', tel_casa = 22224444 
WHERE dpi = 2283761300101;

/*19. Modificar el correo electrónico para el ciudadano con el DPI 4455667780105*/
UPDATE ciudadanos 
SET email = 'zoyelnuevo@mail.com' 
WHERE dpi = 4455667780105;

/*20. Modificar Apellido, dirección, teléfono de casa, teléfono móvil y fecha de nacimiento de algún
ciudadano existente, invente todos los datos.*/
UPDATE ciudadanos 
SET apellido = 'García Mencos', 
   direccion = 'Avenida Las Américas 5-20', 
   tel_casa = 23344556, 
   tel_movil = 50506060, 
   fechanac = '1992-05-15' 
WHERE dpi = 1007928191909;

/*21. Cambiar el nombre de la región agregada en el inciso 13, el nombre debe ser Región 13.*/
UPDATE regiones 
SET nombre = 'Región 13' 
WHERE cod_region = 99;

/*22. Modificar los datos del nivel académico agregado en el inciso 16*/
SET nombre = 'Nivel 16', 
    descripcion = 'nombre modified en la consulta 22' 
WHERE cod_nivel_acad = 9;

SELECT
*
FROM nivelesacademicos;

/*23. Eliminar el nivel académico inventado.*/
DELETE FROM nivelesacademicos
WHERE cod_nivel_acad = 9;

/*24. Eliminar todos los ciudadanos que nacieron en el municipio con el código 2217*/
DELETE FROM ciudadanos 
WHERE cod_muni = 2217;

/*25. Eliminar al ciudadano con DPI 2283761300101*/
DELETE FROM ciudadanos
WHERE dpi = 2283761300101;

/*26. Eliminar a todos los ciudadanos que nacieron en el municipio 101 y que tienen fecha de
nacimiento menor a 1980.*/
DELETE FROM ciudadanos
WHERE cod_muni = 101
	AND fechanac < '1980-01-01';
	
/*27. Eliminar todos los departamentos de la región no. 7*/
DELETE FROM departamentos
WHERE cod_region = 7;

/*28. Eliminar a los ciudadanos con teléfono móvil 33734648 y teléfono de casa 21243830*/
DELETE FROM ciudadanos 
WHERE tel_movil = 33734648
	AND tel_casa = 21243830;