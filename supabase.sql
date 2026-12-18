-- 맥체인 묵상 도장: 구글 로그인 기록 저장용 표
-- Supabase 대시보드 → SQL Editor → New query 에 붙여넣고 Run.
-- (Meditaire가 쓰는 같은 프로젝트에 표만 하나 더 만든다. Meditaire의 saves 표는 건드리지 않음)

create table if not exists public.bible_saves (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.bible_saves enable row level security;

-- 로그인한 본인 행만 읽고 쓸 수 있다
drop policy if exists "bible_saves select own" on public.bible_saves;
create policy "bible_saves select own" on public.bible_saves
  for select using (auth.uid() = user_id);

drop policy if exists "bible_saves insert own" on public.bible_saves;
create policy "bible_saves insert own" on public.bible_saves
  for insert with check (auth.uid() = user_id);

drop policy if exists "bible_saves update own" on public.bible_saves;
create policy "bible_saves update own" on public.bible_saves
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
