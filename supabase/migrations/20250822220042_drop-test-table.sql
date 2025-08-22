
revoke delete on table "public"."test_table" from "anon";

revoke insert on table "public"."test_table" from "anon";

revoke references on table "public"."test_table" from "anon";

revoke select on table "public"."test_table" from "anon";

revoke trigger on table "public"."test_table" from "anon";

revoke truncate on table "public"."test_table" from "anon";

revoke update on table "public"."test_table" from "anon";

revoke delete on table "public"."test_table" from "authenticated";

revoke insert on table "public"."test_table" from "authenticated";

revoke references on table "public"."test_table" from "authenticated";

revoke select on table "public"."test_table" from "authenticated";

revoke trigger on table "public"."test_table" from "authenticated";

revoke truncate on table "public"."test_table" from "authenticated";

revoke update on table "public"."test_table" from "authenticated";

revoke delete on table "public"."test_table" from "service_role";

revoke insert on table "public"."test_table" from "service_role";

revoke references on table "public"."test_table" from "service_role";

revoke select on table "public"."test_table" from "service_role";

revoke trigger on table "public"."test_table" from "service_role";

revoke truncate on table "public"."test_table" from "service_role";

revoke update on table "public"."test_table" from "service_role";

alter table "public"."test_table" drop constraint "test_table_pkey";

drop index if exists "public"."test_table_pkey";

drop table "public"."test_table";

set check_function_bodies = off;

CREATE OR REPLACE FUNCTION public.create_progeny()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
    -- Check if NEW already exists on pedigree table.
    IF EXISTS (SELECT 1 FROM pedigree WHERE horse_id = NEW.horse_id) THEN
        -- Update the existing record
        UPDATE pedigree
        SET 
            father_id = COALESCE(father_id, NEW.father_id),
            mother_id = COALESCE(mother_id, NEW.mother_id)
        WHERE horse_id = NEW.horse_id;
    ELSE
        -- If it does not exist, insert a new record
        /* INSERT INTO pedigree (horse_id, father_id, mother_id)
        VALUES (NEW.horse_id, NEW.father_id, NEW.mother_id); */
        RETURN NEW;
    END IF;
    -- Return NULL to indicate that the trigger has handled the operation
    RETURN NULL;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.remove_profile()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN

  DELETE FROM profiles WHERE id = new.id;
  RETURN new;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.update_updated_at_column()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$function$
;



