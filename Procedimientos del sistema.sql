-- Procedimientos 

CREATE PROCEDURE SacarFicha
    @idPaciente INT
AS
BEGIN
    DECLARE @turno INT

    IF EXISTS (
        SELECT 1 FROM Horario
        WHERE CAST(GETDATE() AS TIME) BETWEEN horaApertura AND horaCierre
    )
    BEGIN
        SELECT @turno = ISNULL(MAX(turno), 0) + 1
        FROM Ficha
        WHERE CAST(FechaYHora AS DATE) = CAST(GETDATE() AS DATE)

        INSERT INTO Ficha (turno, idPaciente)
        VALUES (@turno, @idPaciente)

        PRINT 'Ficha sacada, turno ' + CAST(@turno AS VARCHAR(10))
    END
    ELSE
    BEGIN
        PRINT 'El consultorio está cerrado'
    END
END

---
CREATE PROCEDURE AtenderFicha
    @idFicha INT,
    @motivo VARCHAR(200),
    @diagnostico VARCHAR(500),
    @tratamiento VARCHAR(500)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION

        INSERT INTO Consulta (motivoConsulta, diagnostico, tratamiento, idFicha)
        VALUES (@motivo, @diagnostico, @tratamiento, @idFicha)

        UPDATE Ficha SET Estado = 'Atendido' WHERE idFicha = @idFicha

        COMMIT TRANSACTION
        PRINT 'Consulta registrada'
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
        PRINT 'Algo falló, no se guardó nada'
    END CATCH
END
