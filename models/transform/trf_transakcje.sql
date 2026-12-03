-- Ziarno: 1 wiersz = 1 transakcja (wpis czasu pracy pracownika)
-- Parquet przechowuje schemat i typy, wiec nazwy kolumn i typy sa juz poprawne (DATE, FLOAT64, STRING).
-- Kolumny wybieramy jawnie, a kwoty pieniezne rzutujemy na NUMERIC (dokladna arytmetyka dziesietna).
select
    transakcja_id,
    pracownik_id,
    data_transakcji,
    projekt,
    typ_transakcji,
    godziny,
    cast(stawka_godzinowa as numeric) as stawka_godzinowa,
    cast(kwota as numeric)            as kwota,
    waluta
from {{ source('raw_parquet', 'raw_transakcje') }}
