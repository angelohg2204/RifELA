-- RifELA y GanELA · pega esto en Supabase > SQL Editor > Run
-- Correo del dueño: angelohg2204@gmail.com

create table participants (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 30),
  seats int[] not null check (cardinality(seats) > 0),
  status text not null default 'p' check (status in ('p','r')),  -- p = pagado, r = reservado
  created_at timestamptz not null default now()
);
create table draws (
  prize int primary key check (prize between 1 and 6),
  ticket int not null,
  name text not null,
  created_at timestamptz not null default now()
);
create table live (
  id int primary key check (id = 1),
  data jsonb,
  updated_at timestamptz not null default now()
);

-- Evita números repetidos o fuera de 1-500
create function check_seats() returns trigger language plpgsql as $$
begin
  if exists (select 1 from unnest(new.seats) s where s < 1 or s > 500) then
    raise exception 'Numeros fuera de rango';
  end if;
  if exists (select 1 from participants p where p.id <> new.id and p.seats && new.seats) then
    raise exception 'Hay numeros ocupados';
  end if;
  return new;
end $$;
create trigger t_seats before insert or update of seats on participants
  for each row execute function check_seats();

-- Seguridad: todos leen, solo tu correo escribe
alter table participants enable row level security;
alter table draws enable row level security;
alter table live enable row level security;

create policy "ver" on participants for select to anon, authenticated using (true);
create policy "ver" on draws for select to anon, authenticated using (true);
create policy "ver" on live for select to anon, authenticated using (true);

create policy "dueno" on participants for all to authenticated
  using ((auth.jwt() ->> 'email') = 'angelohg2204@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'angelohg2204@gmail.com');
create policy "dueno" on draws for all to authenticated
  using ((auth.jwt() ->> 'email') = 'angelohg2204@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'angelohg2204@gmail.com');
create policy "dueno" on live for all to authenticated
  using ((auth.jwt() ->> 'email') = 'angelohg2204@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'angelohg2204@gmail.com');

-- En vivo para todos
alter publication supabase_realtime add table participants, draws, live;

-- Permisos de la API (necesarios si en Supabase NO marcaste "Grant API access to new tables automatically")
grant usage on schema public to anon, authenticated;
grant select on participants, draws, live to anon, authenticated;
grant insert, update, delete on participants, draws, live to authenticated;
