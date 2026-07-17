-- 69 - Pulizia RLS clienti e viaggi
-- File rieseguibile. Evita policy SELECT duplicate su transport_customers e trip_quotes.

drop policy if exists transport_customers_manage_operator on public.transport_customers;
drop policy if exists transport_customers_insert_operator on public.transport_customers;
drop policy if exists transport_customers_update_operator on public.transport_customers;
drop policy if exists transport_customers_delete_operator on public.transport_customers;

create policy transport_customers_insert_operator
on public.transport_customers
for insert
to authenticated
with check (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = transport_customers.company_id
      and cm.user_id = auth.uid()
      and cm.role in ('owner', 'admin', 'operator')
  )
);

create policy transport_customers_update_operator
on public.transport_customers
for update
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

create policy transport_customers_delete_operator
on public.transport_customers
for delete
to authenticated
using (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = transport_customers.company_id
      and cm.user_id = auth.uid()
      and cm.role in ('owner', 'admin', 'operator')
  )
);

drop policy if exists trip_quotes_manage_operator on public.trip_quotes;
drop policy if exists trip_quotes_insert_operator on public.trip_quotes;
drop policy if exists trip_quotes_update_operator on public.trip_quotes;
drop policy if exists trip_quotes_delete_operator on public.trip_quotes;

create policy trip_quotes_insert_operator
on public.trip_quotes
for insert
to authenticated
with check (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = trip_quotes.company_id
      and cm.user_id = auth.uid()
      and cm.role in ('owner', 'admin', 'operator')
  )
);

create policy trip_quotes_update_operator
on public.trip_quotes
for update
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

create policy trip_quotes_delete_operator
on public.trip_quotes
for delete
to authenticated
using (
  exists (
    select 1
    from public.company_members cm
    where cm.company_id = trip_quotes.company_id
      and cm.user_id = auth.uid()
      and cm.role in ('owner', 'admin', 'operator')
  )
);
