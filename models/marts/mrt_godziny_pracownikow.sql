{{ config(materialized='table') }}

-- Suma godzin pracy (zaokraglona do pelnej liczby) z podzialem na pracownikow.
-- Laczymy model pracownikow z modelem transakcji kluczem pracownik_id (ref() - odwolanie do innych modeli dbt).
-- Grupujemy po kluczu pracownik_id, a nie tylko po imieniu i nazwisku, bo te moga sie powtarzac.
select
    p.imie,
    p.nazwisko,
    cast(round(sum(t.godziny)) as int64) as suma_godzin
from {{ ref('trf_pracownicy') }} as p
left join {{ ref('trf_transakcje') }} as t
    on p.pracownik_id = t.pracownik_id
group by p.pracownik_id, p.imie, p.nazwisko
