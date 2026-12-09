-- @operation: export
-- @entity: batch
-- @name: Add ATELiER to UHD Bluray Tier 01
-- @exportedAt: 2026-12-09T18:55:35.128Z
-- @opIds: 6862

-- --- BEGIN op 6862 ( update regular_expression "TRaSH UHD Bluray Tier 01" )
update "regular_expressions" set "pattern" = '^(ATELiER|CtrlHD|MainFrame|DON|W4NK3R)$' where "name" = 'TRaSH UHD Bluray Tier 01' and "pattern" = '^(CtrlHD|MainFrame|DON|W4NK3R)$';
-- --- END op 6862
