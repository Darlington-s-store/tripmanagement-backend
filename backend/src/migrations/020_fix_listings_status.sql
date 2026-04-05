-- Add status column to hotels table
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='hotels' AND column_name='status') THEN
        ALTER TABLE hotels ADD COLUMN status VARCHAR(50) DEFAULT 'active';
    END IF;
END $$;

-- Add status column to tour_guides table
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='tour_guides' AND column_name='status') THEN
        ALTER TABLE tour_guides ADD COLUMN status VARCHAR(50) DEFAULT 'active';
    END IF;
END $$;
