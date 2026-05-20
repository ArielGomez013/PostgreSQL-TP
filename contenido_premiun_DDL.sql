CREATE TABLE creator (
   id_creator INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
   name VARCHAR(50) NOT NULL,
   country VARCHAR(50) NOT NULL,
   biography VARCHAR(50) NOT NULL
);

CREATE TABLE publication (
   id_publication INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
   id_creator INT NOT NULL,
   title VARCHAR(50) NOT NULL,
   publication_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   public_suitable BOOLEAN DEFAULT FALSE,

   CONSTRAINT fk_publication_creator
   FOREIGN KEY (id_creator)
   REFERENCES creator(id_creator)
   ON DELETE CASCADE
);

CREATE TABLE subscription (
    id_subscription INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_creator INT NOT NULL,
    cost NUMERIC(12,2) NOT NULL,

    CONSTRAINT fk_subscription_creator
    FOREIGN KEY (id_creator)
    REFERENCES creator(id_creator)
    ON DELETE RESTRICT
);