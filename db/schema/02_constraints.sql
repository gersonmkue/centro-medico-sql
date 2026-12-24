USE centro_medico_sql;

-- 1.Restricciones de unividad (UNIQUE)

ALTER TABLE especialidades
ADD CONSTRAINT uq_especialidad_nombre UNIQUE (nombre);

ALTER TABLE estados_cita
ADD CONSTRAINT uq_estado_nombre UNIQUE (nombre);

ALTER TABLE pacientes
ADD CONSTRAINT uq_paciente_email UNIQUE (email);

ALTER TABLE doctores
ADD CONSTRAINT uq_doctor_email UNIQUE (email);

ALTER TABLE citas
ADD CONSTRAINT uq_doctor_fecha
UNIQUE (id_doctor, fecha_cita);

-- 2. Integridad referencial (FOREIGN KEY)

ALTER TABLE doctores
ADD CONSTRAINT fk_doctor_especialidad
FOREIGN KEY (id_especialidad)
REFERENCES especialidades(id_especialidad)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE citas
ADD CONSTRAINT fk_cita_paciente
FOREIGN KEY (id_paciente)
REFERENCES pacientes(id_paciente)
ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE citas
ADD CONSTRAINT fk_cita_doctor
FOREIGN KEY (id_doctor)
REFERENCES doctores(id_doctor)
ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE citas
ADD CONSTRAINT fk_cita_estado
FOREIGN KEY (id_estado)
REFERENCES estados_cita(id_estado)
ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE historial_clinico
ADD CONSTRAINT fk_historial_paciente
FOREIGN KEY (id_paciente)
REFERENCES pacientes(id_paciente)
ON DELETE RESTRICT
ON UPDATE CASCADE;
