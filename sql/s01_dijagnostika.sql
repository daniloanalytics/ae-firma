
-- 👉 Pitanje 1: svi računi iz Lokala 2 plaćeni gotovinom, sortirani od najstarijeg.



SELECT *
from lokal;

select racun_id, datum_vreme
FROM racun
where lokal_id = 2
and nacin_placanja = 'gotovina'
ORDER BY datum_vreme asc;



-- Pitanje 2: Koliko računa ima svaki lokal? Prikaži lokal_id i broj računa, od lokala sa najviše računa ka najmanjem.

select 
    lokal_id, 
    count(racun_id) as broj_racuna
from racun
group by lokal_id
ORDER BY count(racun_id) desc;

-- Pitanje 3: Koliki je promet svakog lokala? Prikaži naziv lokala (ne ID) i ukupan promet, od najvećeg.
-- Promet = količina × cena sa PDV, sabrano za sve stavke računa. Trebaju ti tabele lokal, racun, stavka_racuna i artikal.

with racun_suma as ( 
    select 
        sr.racun_id,
        sum(sr.kolicina*a.cena_sa_pdv) as promet
    from stavka_racuna sr
    left JOIN artikal a 
        on a.artikal_id = sr.artikal_id
    GROUP BY sr.racun_id
    ORDER BY sr.racun_id asc
    ),
naziv_tab as (
    select 
        l.naziv,
        r.racun_id
    from racun r
    left join lokal l
        on l.lokal_id = r.lokal_id
    )
select 
    nt.naziv, 
    sum(rs.promet)
from naziv_tab nt
left join racun_suma rs 
    on nt.racun_id = rs.racun_id
group by nt.naziv