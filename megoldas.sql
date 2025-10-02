-- 2. feladat
SELECT diakok.nev FROM diakok WHERE diakok.telepules = "Barnamalom";

-- 3. feladat
SELECT orak.datum, orak.terem, orak.orasorszam FROM orak WHERE orak.targy = "angol"
ORDER BY orak.datum ASC, orak.orasorszam;

-- 4. feladat
SELECT orak.csoport, orak.targy, orak.datum FROM orak
WHERE (orak.targy = "matematika" OR orak.targy = "fizika")
AND (orak.csoport LIKE "9%")
ORDER BY orak.targy;

-- 5. feladat
SELECT DISTINCT diakok.telepules AS diakok_szama FROM diakok;

-- 6. feladat
SELECT DISTINCT orak.targy FROM orak
ORDER BY orak.targy;

-- 7. feladat
SELECT diakok.nev, diakok.email, diakok.telefon 
FROM diakok INNER JOIN kapcsolo
ON kapcsolo.diakid = diakok.id INNER JOIN orak
ON kapcsolo.oraid = orak.id
WHERE orak.tanar = "Angol Anna"
AND orak.datum = "2028.11.10";

-- 8. feladat
SELECT diakok.nev FROM diakok
WHERE diakok.telepules = (SELECT diakok.telepules FROM diakok WHERE diakok.nev = "Majer Melinda")
AND diakok.nev <> "Majer Melinda"

-- 9. feladat
SELECT orak.datum, orak.orasorszam, orak.targy, orak.tanar
FROM orak INNER JOIN kapcsolo
ON kapcsolo.oraid = orak.id INNER JOIN diakok
ON kapcsolo.diakid = diakok.id