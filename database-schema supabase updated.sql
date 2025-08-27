-- -------------------------------------------------
-- 1️⃣ Enable Row‑Level Security (once per table)
-- -------------------------------------------------
ALTER TABLE IF EXISTS public.challenges       ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.daily_progress   ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.journal_entries  ENABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.achievements     ENABLE ROW LEVEL SECURITY;

-- -------------------------------------------------
-- 2️⃣ Drop any existing policies (idempotent)
-- -------------------------------------------------
DO $$
BEGIN
    -- challenges
    DROP POLICY IF EXISTS "Users can view own challenges"      ON public.challenges;
    DROP POLICY IF EXISTS "Users can insert own challenges"    ON public.challenges;
    DROP POLICY IF EXISTS "Users can update own challenges"    ON public.challenges;
    DROP POLICY IF EXISTS "Users can delete own challenges"    ON public.challenges;

    -- daily_progress
    DROP POLICY IF EXISTS "Users can view own progress"       ON public.daily_progress;
    DROP POLICY IF EXISTS "Users can insert own progress"     ON public.daily_progress;
    DROP POLICY IF EXISTS "Users can update own progress"     ON public.daily_progress;
    DROP POLICY IF EXISTS "Users can delete own progress"     ON public.daily_progress;

    -- journal_entries
    DROP POLICY IF EXISTS "Users can view own journal entries" ON public.journal_entries;
    DROP POLICY IF EXISTS "Users can insert own journal entries" ON public.journal_entries;
    DROP POLICY IF EXISTS "Users can update own journal entries" ON public.journal_entries;
    DROP POLICY IF EXISTS "Users can delete own journal entries" ON public.journal_entries;

    -- achievements
    DROP POLICY IF EXISTS "Users can view own achievements"   ON public.achievements;
    DROP POLICY IF EXISTS "Users can insert own achievements" ON public.achievements;
    DROP POLICY IF EXISTS "Users can update own achievements" ON public.achievements;
    DROP POLICY IF EXISTS "Users can delete own achievements" ON public.achievements;
END;
$$;

-- -------------------------------------------------
-- 3️⃣ (Re)create the policies – using the performant pattern
-- -------------------------------------------------

/* ---- Challenges ------------------------------------------------- */
CREATE POLICY "Users can view own challenges"
    ON public.challenges
    FOR SELECT TO authenticated
    USING ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can insert own challenges"
    ON public.challenges
    FOR INSERT TO authenticated
    WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can update own challenges"
    ON public.challenges
    FOR UPDATE TO authenticated
    USING ((SELECT auth.uid()) = user_id)
    WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can delete own challenges"
    ON public.challenges
    FOR DELETE TO authenticated
    USING ((SELECT auth.uid()) = user_id);

/* ---- Daily Progress --------------------------------------------- */
CREATE POLICY "Users can view own progress"
    ON public.daily_progress
    FOR SELECT TO authenticated
    USING ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can insert own progress"
    ON public.daily_progress
    FOR INSERT TO authenticated
    WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can update own progress"
    ON public.daily_progress
    FOR UPDATE TO authenticated
    USING ((SELECT auth.uid()) = user_id)
    WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can delete own progress"
    ON public.daily_progress
    FOR DELETE TO authenticated
    USING ((SELECT auth.uid()) = user_id);

/* ---- Journal Entries -------------------------------------------- */
CREATE POLICY "Users can view own journal entries"
    ON public.journal_entries
    FOR SELECT TO authenticated
    USING ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can insert own journal entries"
    ON public.journal_entries
    FOR INSERT TO authenticated
    WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can update own journal entries"
    ON public.journal_entries
    FOR UPDATE TO authenticated
    USING ((SELECT auth.uid()) = user_id)
    WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can delete own journal entries"
    ON public.journal_entries
    FOR DELETE TO authenticated
    USING ((SELECT auth.uid()) = user_id);

/* ---- Achievements ----------------------------------------------- */
CREATE POLICY "Users can view own achievements"
    ON public.achievements
    FOR SELECT TO authenticated
    USING ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can insert own achievements"
    ON public.achievements
    FOR INSERT TO authenticated
    WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can update own achievements"
    ON public.achievements
    FOR UPDATE TO authenticated
    USING ((SELECT auth.uid()) = user_id)
    WITH CHECK ((SELECT auth.uid()) = user_id);

CREATE POLICY "Users can delete own achievements"
    ON public.achievements
    FOR DELETE TO authenticated
    USING ((SELECT auth.uid()) = user_id);