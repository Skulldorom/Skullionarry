-- @operation: export
-- @entity: batch
-- @name: Updated B&W Format per TRaSH
-- @exportedAt: 2026-12-21T17:54:16.346Z
-- @opIds: 7026, 7027, 7028, 7029, 7030, 7031, 7032, 7033, 7034, 7035, 7036, 7037, 7038

-- --- BEGIN op 7026 ( create regular_expression "Noir (Release Group)" )
insert into "regular_expressions" ("name", "pattern", "description", "regex101_id") values ('Noir (Release Group)', '^(Noir)$', NULL, NULL);

insert into "tags" ("name") values ('Release Group') on conflict ("name") do nothing;

INSERT INTO regular_expression_tags (regular_expression_name, tag_name) VALUES ('Noir (Release Group)', 'Release Group');
-- --- END op 7026

-- --- BEGIN op 7027 ( update custom_format "B&W" )
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
VALUES ('B&W', 'Not Noir', 'release_group', 'all', 0, 0);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('B&W', 'Not Noir', 'Noir (Release Group)');
-- --- END op 7027

-- --- BEGIN op 7028 ( update regular_expression "Noir (Release Title)" )
update "regular_expressions" set "name" = 'Noir (Release Title)' where "name" = 'Noir';
-- --- END op 7028

-- --- BEGIN op 7029 ( update custom_format "B&W" )
update "condition_patterns" set "regular_expression_name" = 'Noir (Release Title)' where "custom_format_name" = 'B&W' and "condition_name" = 'Noir' and "regular_expression_name" in ('Noir', 'Noir (Release Title)');
-- --- END op 7029

-- --- BEGIN op 7030 ( update custom_format "B&W" )
UPDATE custom_format_conditions
SET negate = 1, required = 1
WHERE custom_format_name = 'B&W'
  AND name = 'Not Noir'
  AND type = 'release_group'
  AND arr_type = 'all'
  AND negate = 0
  AND required = 0;
-- --- END op 7030

-- --- BEGIN op 7031 ( update custom_format "B&W" )
UPDATE custom_format_conditions
SET arr_type = 'radarr'
WHERE custom_format_name = 'B&W'
  AND name = 'B&W'
  AND type = 'release_title'
  AND arr_type = 'all'
  AND negate = 0
  AND required = 0;
-- --- END op 7031

-- --- BEGIN op 7032 ( update custom_format "B&W" )
UPDATE custom_format_conditions
SET arr_type = 'radarr'
WHERE custom_format_name = 'B&W'
  AND name = 'Darkness and Light'
  AND type = 'release_title'
  AND arr_type = 'all'
  AND negate = 0
  AND required = 0;
-- --- END op 7032

-- --- BEGIN op 7033 ( update custom_format "B&W" )
UPDATE custom_format_conditions
SET arr_type = 'radarr'
WHERE custom_format_name = 'B&W'
  AND name = 'Grayscale'
  AND type = 'release_title'
  AND arr_type = 'all'
  AND negate = 0
  AND required = 0;
-- --- END op 7033

-- --- BEGIN op 7034 ( update custom_format "B&W" )
UPDATE custom_format_conditions
SET arr_type = 'radarr'
WHERE custom_format_name = 'B&W'
  AND name = 'Monochrome'
  AND type = 'release_title'
  AND arr_type = 'all'
  AND negate = 0
  AND required = 0;
-- --- END op 7034

-- --- BEGIN op 7035 ( update custom_format "B&W" )
UPDATE custom_format_conditions
SET arr_type = 'radarr'
WHERE custom_format_name = 'B&W'
  AND name = 'No Minus Color'
  AND type = 'release_title'
  AND arr_type = 'all'
  AND negate = 0
  AND required = 0;
-- --- END op 7035

-- --- BEGIN op 7036 ( update custom_format "B&W" )
UPDATE custom_format_conditions
SET arr_type = 'radarr'
WHERE custom_format_name = 'B&W'
  AND name = 'Noir'
  AND type = 'release_title'
  AND arr_type = 'all'
  AND negate = 0
  AND required = 0;
-- --- END op 7036

-- --- BEGIN op 7037 ( update custom_format "B&W" )
UPDATE custom_format_conditions
SET arr_type = 'radarr'
WHERE custom_format_name = 'B&W'
  AND name = 'Not Noir'
  AND type = 'release_group'
  AND arr_type = 'all'
  AND negate = 1
  AND required = 1;
-- --- END op 7037

-- --- BEGIN op 7038 ( update custom_format "B&W" )
UPDATE custom_format_conditions
SET arr_type = 'radarr'
WHERE custom_format_name = 'B&W'
  AND name = 'Shush Cut'
  AND type = 'release_title'
  AND arr_type = 'all'
  AND negate = 0
  AND required = 0;
-- --- END op 7038
