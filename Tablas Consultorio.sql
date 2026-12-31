
-- Tablas 
CREATE TABLE Paciente(
idPaciente INT IDENTITY(1,1) PRIMARY KEY,
nombrePaciente VARCHAR(500) NOT NULL, 
cedulaPaciente VARCHAR(20) NULL, 
numeroTelefono VARCHAR(8)
)

CREATE TABLE Ficha(
idFicha INT IDENTITY (1,1) PRIMARY KEY, 
turno INT NOT NULL, 
idPaciente INT NOT NULL FOREIGN KEY REFERENCES Paciente(idPaciente),
FechaYHora DATETIME NOT NULL DEFAULT GETDATE(),
Estado VARCHAR(20) NOT NULL DEFAULT 'En espera' CHECK (Estado IN('En espera', 'Atendido'))
)

CREATE TABLE Consulta(
idConsulta INT IDENTITY PRIMARY KEY, 
motivoConsulta VARCHAR(200), 
diagnostico VARCHAR(500), 
tratamiento VARCHAR(500), 
idFicha INT NOT NULL CONSTRAINT FK_consulta_ficha FOREIGN KEY (idFicha) REFERENCES Ficha (idFicha)

)
CREATE TABLE Horario(
idHorario INT IDENTITY PRIMARY KEY,
horaApertura TIME NOT NULL,
horaCierre TIME NOT NULL
)

CREATE TABLE BitacoraFicha(
idBitacora INT IDENTITY PRIMARY KEY,
idFicha INT NOT NULL,
estadoAnterior VARCHAR(20),
estadoNuevo VARCHAR(20),
fecha DATETIME NOT NULL DEFAULT GETDATE(),
usuario VARCHAR(100) NOT NULL DEFAULT SUSER_SNAME()
)