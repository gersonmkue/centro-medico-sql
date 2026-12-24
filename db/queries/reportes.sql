-- Total de citas por doctor
SELECT d.id_doctor,
       CONCAT(d.nombre, ' ', d.apellido) AS doctor,
       COUNT(c.id_cita) AS total_citas
FROM doctores d
LEFT JOIN citas c ON d.id_doctor = c.id_doctor
GROUP BY d.id_doctor, d.nombre, d.apellido;
