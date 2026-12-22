-- @operation: export
-- @entity: batch
-- @name: added FUZZER to release groups
-- @exportedAt: 2026-12-22T18:24:27.521Z
-- @opIds: 720, 721, 722

-- --- BEGIN op 720 ( create regular_expression "FUZZER" )
insert into "regular_expressions" ("name", "pattern", "description", "regex101_id") values ('FUZZER', '(?<=^|[\s.-])JermBox\b', 'Matches "JermBox" when preceded by whitespace, a hyphen or dot', NULL);

insert into "tags" ("name") values ('Release Group') on conflict ("name") do nothing;

INSERT INTO regular_expression_tags (regular_expression_name, tag_name) VALUES ('FUZZER', 'Release Group');
-- --- END op 720

-- --- BEGIN op 721 ( update regular_expression "FUZZER" )
update "regular_expressions" set "pattern" = '(?<=^|[\s.-])FUZZER\b' where "name" = 'FUZZER' and "pattern" = '(?<=^|[\s.-])JermBox\b';
-- --- END op 721

-- --- BEGIN op 722 ( update custom_format "Preferred WEBDL Groups Tier 2" )
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
VALUES ('Preferred WEBDL Groups Tier 2', 'FUZZER', 'release_group', 'all', 0, 0);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('Preferred WEBDL Groups Tier 2', 'FUZZER', 'FUZZER');
-- --- END op 722
