// =============================================
// Iran Oil Industry - Data Load
// =============================================

// --- Clean database ---
MATCH (n) DETACH DELETE n;

// --- Regions ---
CREATE (r1:Region {name: 'Juzestán', population: 4700000})
CREATE (r2:Region {name: 'Bushehr', population: 1200000})
CREATE (r3:Region {name: 'Isfahán', population: 5400000})
CREATE (r4:Region {name: 'Kermanshah', population: 2000000})
CREATE (r5:Region {name: 'Hormozgán', population: 1800000})

// --- Oil Fields ---
CREATE (cp1:OilField {name: 'Ahwaz', daily_production: 750000, year_discovered: 1958})
CREATE (cp2:OilField {name: 'Marun', daily_production: 520000, year_discovered: 1963})
CREATE (cp3:OilField {name: 'Gachsaran', daily_production: 480000, year_discovered: 1928})
CREATE (cp4:OilField {name: 'Aghajari', daily_production: 200000, year_discovered: 1938})
CREATE (cp5:OilField {name: 'Bibi-Hakimeh', daily_production: 130000, year_discovered: 1961})
CREATE (cp6:OilField {name: 'South Pars', daily_production: 600000, year_discovered: 1990})
CREATE (cp7:OilField {name: 'Darquain', daily_production: 160000, year_discovered: 1960})
CREATE (cp8:OilField {name: 'Parsi', daily_production: 90000, year_discovered: 1964})

// --- Refineries ---
CREATE (ref1:Refinery {name: 'Abadán', daily_capacity: 400000, year_founded: 1912})
CREATE (ref2:Refinery {name: 'Isfahán', daily_capacity: 375000, year_founded: 1980})
CREATE (ref3:Refinery {name: 'Bandar Abbas', daily_capacity: 320000, year_founded: 1997})
CREATE (ref4:Refinery {name: 'Teherán', daily_capacity: 250000, year_founded: 1968})
CREATE (ref5:Refinery {name: 'Tabriz', daily_capacity: 110000, year_founded: 1975})
CREATE (ref6:Refinery {name: 'Lavan', daily_capacity: 60000, year_founded: 2005})

// --- Pipelines ---
CREATE (ol1:Pipeline {name: 'Ahwaz-Abadán', length_km: 130, diameter_inches: 42})
CREATE (ol2:Pipeline {name: 'Marun-Isfahán', length_km: 590, diameter_inches: 36})
CREATE (ol3:Pipeline {name: 'Gachsaran-Abadán', length_km: 240, diameter_inches: 30})
CREATE (ol4:Pipeline {name: 'South Pars-Bandar Abbas', length_km: 340, diameter_inches: 48})
CREATE (ol5:Pipeline {name: 'Ahwaz-Isfahán', length_km: 500, diameter_inches: 36})
CREATE (ol6:Pipeline {name: 'Isfahán-Teherán', length_km: 370, diameter_inches: 30})
CREATE (ol7:Pipeline {name: 'Marun-Bandar Abbas', length_km: 680, diameter_inches: 42})

// --- Workers ---
CREATE (t1:Worker {name: 'Ali Rezaei', role: 'Drilling Engineer', years_experience: 12})
CREATE (t2:Worker {name: 'Hossein Moradi', role: 'Refining Technician', years_experience: 8})
CREATE (t3:Worker {name: 'Fatemeh Karimi', role: 'Chemical Engineer', years_experience: 15})
CREATE (t4:Worker {name: 'Mohammad Jafari', role: 'Plant Operator', years_experience: 5})
CREATE (t5:Worker {name: 'Zahra Ahmadi', role: 'Geologist', years_experience: 10})
CREATE (t6:Worker {name: 'Reza Hosseini', role: 'Pipeline Supervisor', years_experience: 20})
CREATE (t7:Worker {name: 'Sara Tehrani', role: 'Production Analyst', years_experience: 7})
CREATE (t8:Worker {name: 'Amir Shahbazi', role: 'Maintenance Technician', years_experience: 3})
CREATE (t9:Worker {name: 'Maryam Noori', role: 'Process Engineer', years_experience: 11})
CREATE (t10:Worker {name: 'Davood Rahmani', role: 'Field Chief', years_experience: 18})
CREATE (t11:Worker {name: 'Parisa Eslami', role: 'Lab Technician', years_experience: 6})
CREATE (t12:Worker {name: 'Karim Bagheri', role: 'Pump Operator', years_experience: 9})

// --- OilField -> Region ---
CREATE (cp1)-[:LOCATED_IN]->(r1)
CREATE (cp2)-[:LOCATED_IN]->(r1)
CREATE (cp3)-[:LOCATED_IN]->(r1)
CREATE (cp4)-[:LOCATED_IN]->(r1)
CREATE (cp5)-[:LOCATED_IN]->(r1)
CREATE (cp6)-[:LOCATED_IN]->(r2)
CREATE (cp7)-[:LOCATED_IN]->(r4)
CREATE (cp8)-[:LOCATED_IN]->(r1)

// --- Refinery -> OilField ---
CREATE (ref1)-[:PROCESSES_FROM]->(cp1)
CREATE (ref1)-[:PROCESSES_FROM]->(cp3)
CREATE (ref2)-[:PROCESSES_FROM]->(cp2)
CREATE (ref2)-[:PROCESSES_FROM]->(cp1)
CREATE (ref3)-[:PROCESSES_FROM]->(cp6)
CREATE (ref3)-[:PROCESSES_FROM]->(cp2)
CREATE (ref4)-[:PROCESSES_FROM]->(cp2)
CREATE (ref5)-[:PROCESSES_FROM]->(cp7)
CREATE (ref6)-[:PROCESSES_FROM]->(cp6)

// --- Pipeline -> Refinery ---
CREATE (ol1)-[:CONNECTS]->(ref1)
CREATE (ol2)-[:CONNECTS]->(ref2)
CREATE (ol3)-[:CONNECTS]->(ref1)
CREATE (ol4)-[:CONNECTS]->(ref3)
CREATE (ol5)-[:CONNECTS]->(ref2)
CREATE (ol6)-[:CONNECTS]->(ref4)
CREATE (ol7)-[:CONNECTS]->(ref3)

// --- Worker -> Refinery ---
CREATE (t2)-[:WORKS_AT]->(ref1)
CREATE (t3)-[:WORKS_AT]->(ref2)
CREATE (t4)-[:WORKS_AT]->(ref1)
CREATE (t7)-[:WORKS_AT]->(ref3)
CREATE (t8)-[:WORKS_AT]->(ref2)
CREATE (t9)-[:WORKS_AT]->(ref3)
CREATE (t11)-[:WORKS_AT]->(ref4)
CREATE (t12)-[:WORKS_AT]->(ref1)

// --- Worker -> OilField ---
CREATE (t1)-[:ASSIGNED_TO]->(cp1)
CREATE (t5)-[:ASSIGNED_TO]->(cp6)
CREATE (t6)-[:ASSIGNED_TO]->(cp2)
CREATE (t10)-[:ASSIGNED_TO]->(cp3);
