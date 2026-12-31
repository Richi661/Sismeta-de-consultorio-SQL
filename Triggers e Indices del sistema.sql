-- Indices

CREATE NONCLUSTERED INDEX IX_Ficha_idPaciente ON Ficha(idPaciente)
CREATE NONCLUSTERED INDEX IX_Consulta_idFicha ON Consulta(idFicha)
CREATE NONCLUSTERED INDEX IX_Ficha_FechaYHora ON Ficha(FechaYHora, Estado)
CREATE NONCLUSTERED INDEX IX_Paciente_nombre ON Paciente(nombrePaciente)

-- Trigger 

CREATE TRIGGER trg_Ficha_CambioEstado
ON Ficha
AFTER UPDATE
AS
BEGIN
    INSERT INTO BitacoraFicha (idFicha, estadoAnterior, estadoNuevo)
    SELECT d.idFicha, d.Estado, i.Estado
    FROM deleted d
    INNER JOIN inserted i ON i.idFicha = d.idFicha
    WHERE d.Estado <> i.Estado
END

