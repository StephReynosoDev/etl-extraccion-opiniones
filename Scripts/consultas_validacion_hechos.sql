USE DataWarehouse;
GO

SELECT
    (SELECT COUNT(*) FROM OpinionesClientes.dbo.Opinion) AS OpinionesOrigen,
    (SELECT COUNT(*) FROM FactOpinion) AS HechosCargados;
GO

SELECT TOP 10 * FROM FactOpinion ORDER BY IdFactOpinion;
GO

SELECT TOP 10
    f.IdFactOpinion,
    t.Fecha,
    c.Nombre AS Cliente,
    p.Nombre AS Producto,
    fu.Nombre AS Fuente,
    s.Nombre AS Sentimiento,
    f.Calificacion
FROM FactOpinion f
JOIN DimTiempo t ON t.IdTiempo = f.IdTiempo
JOIN DimCliente c ON c.IdClienteDW = f.IdClienteDW
JOIN DimProducto p ON p.IdProductoDW = f.IdProductoDW
JOIN DimFuente fu ON fu.IdFuenteDW = f.IdFuenteDW
JOIN DimSentimiento s ON s.IdSentimiento = f.IdSentimiento
ORDER BY f.IdFactOpinion;
GO

SELECT s.Nombre AS Sentimiento, COUNT(*) AS TotalOpiniones
FROM FactOpinion f
JOIN DimSentimiento s ON s.IdSentimiento = f.IdSentimiento
GROUP BY s.Nombre
ORDER BY TotalOpiniones DESC;
GO

SELECT fu.Nombre AS Fuente, COUNT(*) AS TotalOpiniones, AVG(CAST(f.Calificacion AS DECIMAL(4,2))) AS PromedioCalificacion
FROM FactOpinion f
JOIN DimFuente fu ON fu.IdFuenteDW = f.IdFuenteDW
GROUP BY fu.Nombre
ORDER BY TotalOpiniones DESC;
GO

SELECT COUNT(*) AS OpinionesSinCargar
FROM OpinionesClientes.dbo.Opinion o
WHERE NOT EXISTS (SELECT 1 FROM FactOpinion f WHERE f.IdOpinionOrigen = o.id_opinion);
GO
