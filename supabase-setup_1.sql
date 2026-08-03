-- Tabela de lançamentos (serviços/valores)
create table if not exists entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  service text not null,
  value numeric not null,
  payment text not null,
  entry_date date not null,
  created_at timestamptz not null default now()
);

alter table entries enable row level security;

create policy "Usuarios gerenciam seus proprios lancamentos"
  on entries for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Tabela de meta mensal
create table if not exists goals (
  user_id uuid primary key references auth.users(id) on delete cascade,
  amount numeric not null default 0,
  updated_at timestamptz not null default now()
);

alter table goals enable row level security;

create policy "Usuarios gerenciam sua propria meta"
  on goals for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
