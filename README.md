# Sistema de consultorio SQL

Sistema de fichas y consultas para un consultorio médico pequeño, hecho en SQL Server.
Permite llevar el control de los pacientes que ingresan al consultorio,
sus fichas, diagnósticos y tratamientos.

## Qué incluye

- **Tablas:** Paciente, Ficha, Consulta, Horario y BitacoraFicha.
- **SacarFicha:** asigna el turno del día, solo dentro del horario de atención.
- **AtenderFicha:** guarda la consulta y marca la ficha como atendida en una
  transacción, para que no quede un cambio sin el otro.
- **Trigger:** registra en una bitácora cada cambio de estado de una ficha.
- **Vistas:** fichas del día e historial por paciente.
- **Índices:** para agilizar las uniones y búsquedas.

## Orden de ejecución

1. Tablas
2. Procedimientos
3. Vistas
4. Índices
5. Trigger
