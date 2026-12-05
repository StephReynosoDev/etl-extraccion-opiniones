USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE sp_CargarFactOpinion
    @idOpinion INT,
    @idCliente INT,
    @idProducto INT,
    @idFuente INT,
    @calificacion INT,
    @fecha DATE
AS
BEGIN
    DECLARE @idClienteDW INT;
    DECLARE @idProductoDW INT;
    DECLARE @idFuenteDW INT;
    DECLARE @idTiempo INT;
    DECLARE @idSentimiento INT;

    IF EXISTS (SELECT 1 FROM FactOpinion WHERE IdOpinionOrigen = @idOpinion)
    BEGIN
        SELECT 'OMITIDO';
        RETURN;
    END

    IF @calificacion IS NULL OR @calificacion NOT BETWEEN 1 AND 5
    BEGIN
        SELECT 'RECHAZADO: calificacion invalida';
        RETURN;
    END

    IF @fecha IS NULL
    BEGIN
        SELECT 'RECHAZADO: fecha vacia';
        RETURN;
    END

    SELECT @idClienteDW = IdClienteDW FROM DimCliente WHERE IdClienteOrigen = @idCliente;
    SELECT @idProductoDW = IdProductoDW FROM DimProducto WHERE IdProductoOrigen = @idProducto;
    SELECT @idFuenteDW = IdFuenteDW FROM DimFuente WHERE IdFuenteOrigen = @idFuente;
    SELECT @idTiempo = IdTiempo FROM DimTiempo WHERE Fecha = @fecha;
    SELECT @idSentimiento = IdSentimiento FROM DimSentimiento
    WHERE Nombre = CASE WHEN @calificacion >= 4 THEN 'Positivo'
                        WHEN @calificacion = 3 THEN 'Neutro'
                        ELSE 'Negativo' END;

    IF @idClienteDW IS NULL
    BEGIN
        SELECT 'RECHAZADO: el cliente no existe en DimCliente';
        RETURN;
    END

    IF @idProductoDW IS NULL
    BEGIN
        SELECT 'RECHAZADO: el producto no existe en DimProducto';
        RETURN;
    END

    IF @idFuenteDW IS NULL
    BEGIN
        SELECT 'RECHAZADO: la fuente no existe en DimFuente';
        RETURN;
    END

    IF @idTiempo IS NULL
    BEGIN
        SELECT 'RECHAZADO: la fecha no existe en DimTiempo';
        RETURN;
    END

    IF @idSentimiento IS NULL
    BEGIN
        SELECT 'RECHAZADO: el sentimiento no existe en DimSentimiento';
        RETURN;
    END

    INSERT INTO FactOpinion (IdOpinionOrigen, IdTiempo, IdClienteDW, IdProductoDW, IdFuenteDW, IdSentimiento, Calificacion)
    VALUES (@idOpinion, @idTiempo, @idClienteDW, @idProductoDW, @idFuenteDW, @idSentimiento, @calificacion);

    SELECT 'INSERTADO';
END
GO
