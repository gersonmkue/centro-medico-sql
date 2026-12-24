-- Historial de un paciente específico
SELECT p.nombre, p.apellido,
       h.fecha_registro, h.diagnostico, h.tratamiento
FROM historial_clinico h
JOIN pacientes p ON h.id_paciente = p.id_paciente
WHERE p.id_paciente = 1;
