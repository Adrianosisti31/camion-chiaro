-- 68 - Anagrafica clienti, preventivi viaggio e report mensili
-- File rieseguibile. Aggiunge clienti aziendali e viaggi/preventivi salvati dal calcolatore margini.

create extension if not exists pgcrypto;

create table if not exists public.transport_customers (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  name text not null,
  vat_number text,
  contact_name text,
  phone text,
  email text,
  address text,
  notes text,
  status text not null default 'active' check (status in ('active', 'paused', 'archived')),
  created_by_user_id uuid references auth.users(id) on delete set null default auth.uid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.trip_quotes (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  customer_id uuid references public.transport_customers(id) on delete set null,
  customer_name text,
  quote_code text,
  title text not null default 'Viaggio',
  status text not null default 'quote' check (status in ('quote', 'confirmed', 'completed', 'lost', 'archived')),
  route_mode text not null default 'outbound' check (route_mode in ('outbound', 'returnOnly', 'roundTrip')),
  outbound_km numeric(12, 2) not null default 0 check (outbound_km >= 0),
  return_km numeric(12, 2) not null default 0 check (return_km >= 0),
  calculated_km numeric(12, 2) not null default 0 check (calculated_km >= 0),
  outbound_sale_price_cents integer not null default 0 check (outbound_sale_price_cents >= 0),
  return_sale_price_cents integer not null default 0 check (return_sale_price_cents >= 0),
  total_sale_price_cents integer not null default 0 check (total_sale_price_cents >= 0),
  currency text not null default 'EUR',
  fuel_liters numeric(12, 2) not null default 0 check (fuel_liters >= 0),
  fuel_cost_cents integer not null default 0 check (fuel_cost_cents >= 0),
  fuel_price_cents integer not null default 0 check (fuel_price_cents >= 0),
  km_per_liter numeric(12, 2) not null default 0 check (km_per_liter >= 0),
  driver_hours numeric(12, 2) not null default 0 check (driver_hours >= 0),
  driver_cost_cents integer not null default 0 check (driver_cost_cents >= 0),
  service_hours numeric(12, 2) not null default 0 check (service_hours >= 0),
  tolls_cents integer not null default 0 check (tolls_cents >= 0),
  subcontractor_cost_cents integer not null default 0 check (subcontractor_cost_cents >= 0),
  fixed_cost_share_cents integer not null default 0 check (fixed_cost_share_cents >= 0),
  extra_cost_cents integer not null default 0 check (extra_cost_cents >= 0),
  total_cost_cents integer not null default 0 check (total_cost_cents >= 0),
  margin_cents integer not null default 0,
  margin_percent numeric(8, 2) not null default 0,
  target_margin_percent numeric(8, 2) not null default 0 check (target_margin_percent >= 0),
  occurred_at date not null default current_date,
  notes text,
  created_by_user_id uuid references auth.users(id) on delete set null default auth.uid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists transport_customers_company_status_name_idx
on public.transport_customers (company_id, status, name);

create index if not exists trip_quotes_company_date_idx
on public.trip_quotes (company_id, occurred_at desc, created_at desc);

create index if not exists trip_quotes_company_customer_date_idx
on public.trip_quotes (company_id, customer_id, occurred_at desc)
where customer_id is not null;

alter table public.transport_customers enable row level security;
alter table public.trip_quotes enable row level security;

grant select, insert, update, delete on public.transport_customers to authenticated;
grant select, insert, update, delete on public.trip_quotes to authenticated;

drop policy if exists transport_customers_select_member on public.transport_customers;
create policy transport_customers_select_member
on public.transport_customers
for select
to authenticated
using (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = transport_customers.company_id
      and cm.user_id = auth.uid()
  )
);

drop policy if exists transport_customers_manage_operator on public.transport_customers;
create policy transport_customers_manage_operator
on public.transport_customers
for all
to authenticated
using (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = transport_customers.company_id
      and cm.user_id = auth.uid()
      and cm.role in ('owner', 'admin', 'operator')
  )
)
with check (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = transport_customers.company_id
      and cm.user_id = auth.uid()
      and cm.role in ('owner', 'admin', 'operator')
  )
);

drop policy if exists trip_quotes_select_member on public.trip_quotes;
create policy trip_quotes_select_member
on public.trip_quotes
for select
to authenticated
using (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = trip_quotes.company_id
      and cm.user_id = auth.uid()
  )
);

drop policy if exists trip_quotes_manage_operator on public.trip_quotes;
create policy trip_quotes_manage_operator
on public.trip_quotes
for all
to authenticated
using (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = trip_quotes.company_id
      and cm.user_id = auth.uid()
      and cm.role in ('owner', 'admin', 'operator')
  )
)
with check (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = trip_quotes.company_id
      and cm.user_id = auth.uid()
      and cm.role in ('owner', 'admin', 'operator')
  )
);
