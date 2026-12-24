USE centro_medico_sql;

-- Índice para consultas por fecha de cita
CREATE INDEX idx_citas_fecha_cita
ON citas (fecha_cita);
