-- User action needed: run this in the Supabase SQL editor, same as every
-- other migration this session.

-- Engine number was never captured anywhere in the schema -- only VIN
-- exists as a vehicle identifier. Nullable, same as vin: not every vehicle
-- (especially older intake records) will have this on file.
alter table vehicles add column if not exists engine_number text;
