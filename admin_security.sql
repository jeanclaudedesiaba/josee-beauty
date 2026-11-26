-- Josée Beauty: secure admin access limited to the administrator UID.
-- Preserve the existing public INSERT policy for booking submissions.
ALTER TABLE public.reservations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.reservations ADD COLUMN IF NOT EXISTS status text DEFAULT 'pending';
GRANT SELECT, UPDATE, DELETE ON TABLE public.reservations TO authenticated;

DROP POLICY IF EXISTS "Josée Beauty admin select" ON public.reservations;
CREATE POLICY "Josée Beauty admin select" ON public.reservations
FOR SELECT TO authenticated
USING (auth.uid() = '90689683-f4f6-4bb3-97d4-e74cf8c55a77'::uuid);

DROP POLICY IF EXISTS "Josée Beauty admin update" ON public.reservations;
CREATE POLICY "Josée Beauty admin update" ON public.reservations
FOR UPDATE TO authenticated
USING (auth.uid() = '90689683-f4f6-4bb3-97d4-e74cf8c55a77'::uuid)
WITH CHECK (auth.uid() = '90689683-f4f6-4bb3-97d4-e74cf8c55a77'::uuid);

DROP POLICY IF EXISTS "Josée Beauty admin delete" ON public.reservations;
CREATE POLICY "Josée Beauty admin delete" ON public.reservations
FOR DELETE TO authenticated
USING (auth.uid() = '90689683-f4f6-4bb3-97d4-e74cf8c55a77'::uuid);
