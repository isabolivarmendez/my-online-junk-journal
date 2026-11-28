-- Run once in Supabase SQL Editor to enable incremental saves. Existing data is unchanged.
create or replace function public.patch_journal_v23(changes jsonb, ordered_ids jsonb)
returns void language plpgsql security invoker set search_path = '' as $$
declare uid uuid := auth.uid(); current_pages jsonb; result jsonb;
begin
 if uid is null then raise exception 'Authentication required'; end if;
 insert into public.journals(user_id,pages) values(uid,'[]'::jsonb) on conflict(user_id) do nothing;
 select j.pages into current_pages from public.journals j where j.user_id=uid for update;
 select coalesce(jsonb_agg(coalesce(old.p,'{}'::jsonb)||coalesce(delta.p,'{}'::jsonb) order by ids.n),'[]'::jsonb) into result
 from jsonb_array_elements_text(ordered_ids) with ordinality ids(id,n)
 left join lateral (select p from jsonb_array_elements(current_pages) p where p->>'id'=ids.id limit 1) old on true
 left join lateral (select p from jsonb_array_elements(changes) p where p->>'id'=ids.id limit 1) delta on true;
 if exists(select 1 from jsonb_array_elements(result) p where not (p ? 'id')) then raise exception 'Missing page; reload journal'; end if;
 update public.journals set pages=result where user_id=uid;
end; $$;
revoke all on function public.patch_journal_v23(jsonb,jsonb) from public, anon;
grant execute on function public.patch_journal_v23(jsonb,jsonb) to authenticated;
