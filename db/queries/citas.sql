-- Citas con información completa
SELECT c.id_cita,
       CONCAT(p.nombre, ' ', p.apellido) AS paciente,
       CONCAT(d.nombre, ' ', d.apellido) AS doctor,
       e.nombre AS estado,
       c.fecha_cita, c.motivo
FROM citas c
JOIN pacientes p ON c.id_paciente = p.id_paciente
JOIN doctores d ON c.id_doctor = d.id_doctor
JOIN estados_cita e ON c.id_estado = e.id_estado;
