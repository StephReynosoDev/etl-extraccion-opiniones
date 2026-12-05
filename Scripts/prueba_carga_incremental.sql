USE OpinionesClientes;
GO

INSERT INTO Opinion (id_cliente, id_producto, id_fuente, calificacion, comentario, fecha)
SELECT TOP 1 id_cliente, id_producto, id_fuente, 5, 'Prueba de carga incremental', fecha
FROM Opinion
ORDER BY id_opinion;
GO

SELECT TOP 3 * FROM Opinion ORDER BY id_opinion DESC;
GO
