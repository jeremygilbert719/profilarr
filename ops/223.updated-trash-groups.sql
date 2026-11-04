-- @operation: export
-- @entity: batch
-- @name: updated trash groups
-- @exportedAt: 2026-11-04T15:45:31.096Z
-- @opIds: 2955, 2956, 2957, 2958

-- --- BEGIN op 2955 ( update custom_format "1080p TV Trash Groups" )
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
VALUES ('1080p TV Trash Groups', 'TURG', 'release_title', 'all', 0, 0);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('1080p TV Trash Groups', 'TURG', 'TURG');
-- --- END op 2955

-- --- BEGIN op 2956 ( update custom_format "1080p TV Trash Groups" )
UPDATE custom_format_conditions
SET arr_type = 'sonarr'
WHERE custom_format_name = '1080p TV Trash Groups'
  AND name = 'TURG'
  AND type = 'release_title'
  AND arr_type = 'all'
  AND negate = 0
  AND required = 0;
-- --- END op 2956

-- --- BEGIN op 2957 ( update quality_profile "1080p Preferred Personal" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT '1080p Preferred Personal', '1080p WEBRip', 'sonarr', 2000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = '1080p Preferred Personal'
    AND custom_format_name = '1080p WEBRip'
    AND arr_type = 'sonarr'
);
-- --- END op 2957

-- --- BEGIN op 2958 ( update quality_profile "1080p Preferred Personal" )
UPDATE quality_profile_qualities
SET enabled = 1
WHERE quality_profile_name = '1080p Preferred Personal'
  AND quality_name = 'WEBRip-1080p'
  AND quality_group_name IS NULL
  AND position = 1
  AND enabled = 0
  AND upgrade_until = 0;
-- --- END op 2958
