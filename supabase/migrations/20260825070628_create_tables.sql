create table public.properties (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable RLS
alter table public.properties enable row level security;