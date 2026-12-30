-- liquibase formatted sql
--
-- Brings a database of the released 5.1.0 to 5.1.1. These changes were first written in update_db_regularexpression_5.0.1_5.1.0.sql,
-- after 5.1.0 was built: a database already at 5.1.0 never runs a script whose target is 5.1.0 or below. The guards mark a change that is
-- already there as ran.
--

-- changeset regularexpression:update_db_regularexpression_5.1.0_5.1.1.sql
-- preconditions onFail:MARK_RAN onError:WARN
-- comment formerly update_db_regularexpression_5.0.1_5.1.0.sql
-- comment The default Email expression refused valid addresses (extension longer than 4 letters, plus sign) and PostgreSQL, which stored its backslashes doubled, refused every address. It is replaced by the expression of the HTML standard, written without any backslash and with at least one dot in the domain; an expression changed by the administrator is kept
UPDATE regularexpression_regular_expression SET regular_expression_value = '(^[a-zA-Z0-9!#$%&''*+/=?^-~.-]+@[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?([.][a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$)|(^$)' WHERE title = 'Email' AND regular_expression_value = '(^([a-zA-Z0-9]+(([\\.\\-\\_]?[a-zA-Z0-9]+)+)?)\\@(([a-zA-Z0-9]+[\\.\\-\\_])+[a-zA-Z]{2,4})$)|(^$)';
