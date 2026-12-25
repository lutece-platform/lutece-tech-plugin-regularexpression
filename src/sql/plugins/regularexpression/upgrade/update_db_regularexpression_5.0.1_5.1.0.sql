-- liquibase formatted sql
-- changeset regularexpression:update_db_regularexpression_5.0.1_5.1.0.sql
-- preconditions onFail:MARK_RAN onError:WARN
-- comment The default Email expression refused valid addresses (extension longer than 4 letters, plus sign) and PostgreSQL, which stored its backslashes doubled, refused every address. It is replaced by the expression of the HTML standard, written without any backslash and with at least one dot in the domain; an expression changed by the administrator is kept
UPDATE regularexpression_regular_expression SET regular_expression_value = '(^[a-zA-Z0-9!#$%&''*+/=?^-~.-]+@[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?([.][a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$)|(^$)' WHERE title = 'Email' AND regular_expression_value = '(^([a-zA-Z0-9]+(([\\.\\-\\_]?[a-zA-Z0-9]+)+)?)\\@(([a-zA-Z0-9]+[\\.\\-\\_])+[a-zA-Z]{2,4})$)|(^$)';
