CREATE TABLE modelos_ia(
  id_modelo INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre_comercial VARCHAR(50),
  empresa VARCHAR(50),
  version VARCHAR(50)
);

CREATE TABLE usuarios (
  id_usuario INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  alias VARCHAR(50),
  correo VARCHAR(50),
  fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE prompts (
  id_prompt INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  id_modelo INT NOT NULL,
  id_usuario INT NOT NULL,
  fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  calificacion VARCHAR(10),

  CONSTRAINT fk_prompt_modelo
  FOREIGN KEY (id_modelo)
  REFERENCES modelos_ia(id_modelo)
  ON DELETE RESTRICT,
  
  CONSTRAINT fk_prompt_usuario
  FOREIGN KEY (id_usuario)
  REFERENCES usuarios(id_usuario)
  ON DELETE RESTRICT
);

CREATE TABLE etiquetas(
  id_etiqueta INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre_etiqueta VARCHAR (50),
  descripcion VARCHAR(50)
);

CREATE TABLE prompts_etiquetas(
  id_prompt INT NOT NULL,
  id_etiqueta INT NOT NULL,
  
  PRIMARY KEY(id_prompt,id_etiqueta),
  
  CONSTRAINT fk_promptsEtiquetas_prompt
  FOREIGN KEY (id_prompt)
  REFERENCES prompts(id_prompt)
  ON DELETE RESTRICT,
  
  CONSTRAINT fk_promptsEtiquetas_usuario
  FOREIGN KEY (id_etiqueta)
  REFERENCES etiquetas(id_etiqueta)
  ON DELETE RESTRICT
);