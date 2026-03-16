-- Add new columns to responses table
ALTER TABLE responses
  ADD COLUMN IF NOT EXISTS days        text[],
  ADD COLUMN IF NOT EXISTS dates       text[],
  ADD COLUMN IF NOT EXISTS interests   text[],
  ADD COLUMN IF NOT EXISTS suggestions text;

-- Drop the old column and RPC that are no longer used
ALTER TABLE responses DROP COLUMN IF EXISTS selections;
DROP FUNCTION IF EXISTS get_results();

-- Allow anyone to read responses (needed to show histograms)
DROP POLICY IF EXISTS "allow anon select" ON responses;
CREATE POLICY "allow anon select"
  ON responses FOR SELECT
  TO anon
  USING (true);
