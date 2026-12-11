-- Koliki je promet svakog lokala? Prikaži naziv lokala (ne ID) i ukupan promet, od najvećeg ka najmanjem.
-- Promet = kolicina × cena_sa_pdv, sabrano za sve stavke računa. Trebaju ti tabele lokal, racun, stavka_racuna i artikal.

with racun_sum as (
select 
    sr.racun_id,
    sum(a.cena_sa_pdv*sr.kolicina) "promet"
from artikal a
join stavka_racuna sr
 on sr.artikal_id = a.artikal_id
group by sr.racun_id
)
select 
    l.naziv,
    sum(rs."promet") "ukupan_promet"
from racun r
left join racun_sum rs
on rs.racun_id = r.racun_id
left join lokal l
on l.lokal_id = r.lokal_id
group by l.naziv
order by sum(rs."promet") desc