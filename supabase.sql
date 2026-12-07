-- Pegar en Supabase → SQL Editor → Run (una sola vez)

-- 1) Tabla de configuración (una sola fila)
create table if not exists public.slideshow (
  id int primary key default 1,
  delay_seconds int not null default 5,
  images jsonb not null default '[]'::jsonb,
  show_logo boolean not null default true,
  updated_at timestamptz default now(),
  constraint slideshow_single_row check (id = 1)
);
insert into public.slideshow (id) values (1) on conflict do nothing;

alter table public.slideshow enable row level security;
create policy "slideshow lectura publica" on public.slideshow for select using (true);
create policy "slideshow edicion publica" on public.slideshow for update using (true) with check (true);

-- 2) Bucket público para las imágenes
insert into storage.buckets (id, name, public) values ('slides', 'slides', true)
on conflict (id) do nothing;

create policy "slides lectura" on storage.objects for select using (bucket_id = 'slides');
create policy "slides subir"   on storage.objects for insert with check (bucket_id = 'slides');
create policy "slides borrar"  on storage.objects for delete using (bucket_id = 'slides');

-- Si ya habías creado la tabla antes, alcanza con correr solo esta línea:
alter table public.slideshow add column if not exists show_logo boolean not null default true;
