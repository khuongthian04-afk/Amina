-- AMINA database schema. Run in Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
create table if not exists public.stories (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  slug text not null unique,
  author text,
  category text not null check (category in ('main','personal','event')),
  status text not null default 'Đang cập nhật',
  synopsis text default '',
  cover_url text,
  genres text[] not null default '{}',
  published boolean not null default false,
  created_by uuid not null default auth.uid() references auth.users(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table if not exists public.chapters (
  id uuid primary key default gen_random_uuid(),
  story_id uuid not null references public.stories(id) on delete cascade,
  title text not null,
  slug text not null,
  chapter_number integer not null check (chapter_number > 0),
  content_html text not null default '',
  published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(story_id, slug),
  unique(story_id, chapter_number)
);
create index if not exists stories_public_idx on public.stories(published, created_at desc);
create index if not exists chapters_order_idx on public.chapters(story_id, chapter_number asc);

alter table public.admins enable row level security;
alter table public.stories enable row level security;
alter table public.chapters enable row level security;

-- Public visitors can only read published stories and chapters belonging to published stories.
create policy "public read published stories" on public.stories for select using (published = true or exists (select 1 from public.admins a where a.user_id = auth.uid()));
create policy "admins manage stories" on public.stories for all using (exists (select 1 from public.admins a where a.user_id = auth.uid())) with check (exists (select 1 from public.admins a where a.user_id = auth.uid()));
create policy "public read published chapters" on public.chapters for select using (published = true and exists (select 1 from public.stories s where s.id = story_id and s.published = true) or exists (select 1 from public.admins a where a.user_id = auth.uid()));
create policy "admins manage chapters" on public.chapters for all using (exists (select 1 from public.admins a where a.user_id = auth.uid())) with check (exists (select 1 from public.admins a where a.user_id = auth.uid()));
create policy "admins read admin list" on public.admins for select using (user_id = auth.uid());

-- Create a public bucket for book covers. Keep chapter text in the database.
insert into storage.buckets (id, name, public) values ('amina-media','amina-media',true) on conflict (id) do nothing;
create policy "public read AMINA media" on storage.objects for select using (bucket_id = 'amina-media');
create policy "admins upload AMINA media" on storage.objects for insert with check (bucket_id = 'amina-media' and exists (select 1 from public.admins a where a.user_id = auth.uid()));
create policy "admins update AMINA media" on storage.objects for update using (bucket_id = 'amina-media' and exists (select 1 from public.admins a where a.user_id = auth.uid()));
create policy "admins delete AMINA media" on storage.objects for delete using (bucket_id = 'amina-media' and exists (select 1 from public.admins a where a.user_id = auth.uid()));
