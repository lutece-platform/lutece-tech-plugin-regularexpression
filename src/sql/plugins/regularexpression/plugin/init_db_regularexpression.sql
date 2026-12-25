-- liquibase formatted sql
-- changeset regularexpression:init_db_regularexpression.sql
-- preconditions onFail:MARK_RAN onError:WARN
--
-- Dumping data in table regularexpression_regular_expression
--
INSERT INTO regularexpression_regular_expression (title, regular_expression_value, valid_exemple, information_message, error_message) VALUES ('Fichier JPG', 'image\/jpeg', 'image/jpeg', 'Expression régulière pour les fichiers de type jpeg.', 'Le format du fichier n''est pas valide. Veuillez choisir une image de type jpeg.');
INSERT INTO regularexpression_regular_expression (title, regular_expression_value, valid_exemple, information_message, error_message) VALUES ('Email', '(^[a-zA-Z0-9!#$%&''*+/=?^-~.-]+@[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?([.][a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$)|(^$)', 'admin@lutece.fr', 'Expression régulière pour les emails.', 'Le format de l''email est incorrect.');
