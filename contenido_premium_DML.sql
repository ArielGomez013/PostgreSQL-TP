INSERT INTO creator (name,country,biography) VALUES
('Emannuel','España','Autor de novelas');

INSERT INTO publication (id_creator, title, publication_date, public_suitable) VALUES
(1,'Qsy',CURRENT_TIMESTAMP, 'yes');

INSERT INTO subscription (id_creator, cost) VALUES
(1,18000.00);