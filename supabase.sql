create table professors(id uuid primary key references auth.users on delete cascade, name text not null);
create table prof_status(id uuid primary key references professors on delete cascade,
  place text not null check (char_length(place)<=80), until timestamptz not null check (until < now()+interval '5 hours'));
alter table professors enable row level security;
alter table prof_status enable row level security;
grant select on professors, prof_status to anon, authenticated;
grant insert, update on prof_status to authenticated;
create policy names on professors for select using (true);
create policy live on prof_status for select using (until>now() or auth.uid()=id);
create policy ins on prof_status for insert to authenticated with check (auth.uid()=id);
create policy upd on prof_status for update to authenticated using (auth.uid()=id) with check (auth.uid()=id);
-- Add a professor: create the user in Authentication, then:
-- insert into professors values ('USER-UUID','Prof. Name');
