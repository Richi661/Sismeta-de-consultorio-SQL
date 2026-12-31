
-- Vista de fichas 

CREATE VIEW vFichasHoy AS
SELECT f.turno, p.nombrePaciente, f.FechaYHora, f.Estado
FROM Ficha f
INNER JOIN Paciente p ON p.idPaciente = f.idPaciente
WHERE CAST(f.FechaYHora AS DATE) = CAST(GETDATE() AS DATE)
GO

-- Vista de Historial de Pacientes 

CREATE VIEW vHistorialPaciente AS
SELECT p.nombrePaciente, f.FechaYHora, c.motivoConsulta, c.diagnostico, c.tratamiento
FROM Paciente p
INNER JOIN Ficha f ON f.idPaciente = p.idPaciente
INNER JOIN Consulta c ON c.idFicha = f.idFicha
