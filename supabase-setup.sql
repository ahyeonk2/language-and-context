-- 기사 댓글 표 만들기: Supabase > SQL Editor 에 통째로 붙여 넣고 Run
create table if not exists public.comments (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  page text not null default 'gay-article-v2',
  name text check (name is null or char_length(name) <= 20),
  body text not null check (char_length(body) between 1 and 1000)
);
alter table public.comments enable row level security;

-- 누구나(로그인 없이) 읽기
drop policy if exists "comments_read" on public.comments;
create policy "comments_read" on public.comments for select to anon, authenticated using (true);

-- 누구나(로그인 없이) 쓰기. 고치기·지우기는 안 됨(지우기는 Table Editor에서 주인만)
drop policy if exists "comments_insert" on public.comments;
create policy "comments_insert" on public.comments for insert to anon, authenticated
  with check (char_length(body) between 1 and 1000 and (name is null or char_length(name) <= 20));

grant select, insert on public.comments to anon, authenticated;
