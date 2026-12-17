-- Persistent public comments for ahyeonk2.github.io/language-and-context/.
-- Dedicated table: existing project data and policies are not changed.
create table public.language_article_comments (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  page text not null default 'gay-article-v2' check (page = 'gay-article-v2'),
  name text check (name is null or char_length(name) <= 20),
  body text not null check (char_length(btrim(body)) between 1 and 1000)
);
alter table public.language_article_comments enable row level security;
create index language_article_comments_page_id_idx
  on public.language_article_comments (page, id desc);
revoke all on public.language_article_comments from public, anon, authenticated;
grant select on public.language_article_comments to anon, authenticated;
grant insert (name, body, page) on public.language_article_comments to anon, authenticated;
create policy article_comments_read on public.language_article_comments
  for select to anon, authenticated using (page = 'gay-article-v2');
create policy article_comments_insert on public.language_article_comments
  for insert to anon, authenticated with check (
    page = 'gay-article-v2'
    and char_length(btrim(body)) between 1 and 1000
    and (name is null or char_length(name) <= 20)
  );
comment on table public.language_article_comments is
  'Shared anonymous reader comments for language-and-context; public read/insert, owner moderation only.';
notify pgrst, 'reload schema';
