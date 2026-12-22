-- @operation: export
-- @entity: batch
-- @name: added DSCP for streaming service
-- @exportedAt: 2026-12-22T18:12:17.861Z
-- @opIds: 715, 716, 717, 718

-- --- BEGIN op 715 ( create regular_expression "DSCP" )
insert into "regular_expressions" ("name", "pattern", "description", "regex101_id") values ('DSCP', '\b(NF|Netflix)\b', 'Netflix is an American subscription video on-demand over-the-top streaming service. The service primarily distributes original and acquired films and television shows from various genres, and it is available internationally in multiple languages.', NULL);

insert into "tags" ("name") values ('Streaming Service') on conflict ("name") do nothing;

INSERT INTO regular_expression_tags (regular_expression_name, tag_name) VALUES ('DSCP', 'Streaming Service');

insert into "tags" ("name") values ('WEB-DL') on conflict ("name") do nothing;

INSERT INTO regular_expression_tags (regular_expression_name, tag_name) VALUES ('DSCP', 'WEB-DL');
-- --- END op 715

-- --- BEGIN op 716 ( update regular_expression "DSCP" )
update "regular_expressions" set "pattern" = '\b(DSCP)\b' where "name" = 'DSCP' and "pattern" = '\b(NF|Netflix)\b';
-- --- END op 716

-- --- BEGIN op 717 ( create custom_format "DSCP" )
insert into "custom_formats" ("name", "description") values ('DSCP', '');
-- --- END op 717

-- --- BEGIN op 718 ( update custom_format "DSCP" )
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
VALUES ('DSCP', 'DSCP', 'release_title', 'all', 0, 1);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('DSCP', 'DSCP', 'DSCP');
-- --- END op 718
