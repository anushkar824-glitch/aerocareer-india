-- AeroCareer India database schema
create table if not exists profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  preferred_role text,
  preferred_location text,
  education text,
  experience_years numeric default 0,
  is_admin boolean default false,
  created_at timestamptz default now()
);

create table if not exists airlines (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  name text not null,
  code text,
  careers_url text not null,
  logo_url text,
  active boolean default true,
  created_at timestamptz default now()
);

create table if not exists jobs (
  id uuid primary key default gen_random_uuid(),
  airline_id uuid references airlines(id) on delete cascade,
  title text not null,
  category text not null,
  location text,
  experience text,
  description text,
  salary_text text,
  source_url text not null,
  source_name text not null,
  verified_live boolean default false,
  verified_at timestamptz,
  closing_date date,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists saved_jobs (
  user_id uuid references auth.users(id) on delete cascade,
  job_id uuid references jobs(id) on delete cascade,
  created_at timestamptz default now(),
  primary key(user_id, job_id)
);

create table if not exists applications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  job_id uuid references jobs(id) on delete cascade,
  status text default 'Interested',
  notes text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists job_alerts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  role text,
  location text,
  category text,
  enabled boolean default true,
  created_at timestamptz default now()
);

alter table profiles enable row level security;
alter table saved_jobs enable row level security;
alter table applications enable row level security;
alter table job_alerts enable row level security;

create policy "profiles own row" on profiles for all using (auth.uid() = id);
create policy "saved jobs own rows" on saved_jobs for all using (auth.uid() = user_id);
create policy "applications own rows" on applications for all using (auth.uid() = user_id);
create policy "alerts own rows" on job_alerts for all using (auth.uid() = user_id);
