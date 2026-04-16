// =============================================
// Presentation Queries - Iran Oil Network
// =============================================

// 1. count() — Staff per refinery
MATCH (r:Refinery)<-[:WORKS_AT]-(w:Worker)
RETURN r.name AS refinery,
       count(w) AS active_staff
ORDER BY active_staff DESC;

// 2. collect() + sum() — Oil fields per region
MATCH (f:OilField)-[:LOCATED_IN]->(r:Region)
RETURN r.name AS region,
       collect(f.name) AS fields,
       sum(f.daily_production) AS total_barrels
ORDER BY total_barrels DESC;

// 3. size() — Pipeline connectivity per refinery
MATCH (r:Refinery)<-[:CONNECTS]-(p:Pipeline)
WITH r, collect(p.name) AS pipelines
RETURN r.name AS refinery,
       pipelines,
       size(pipelines) AS incoming_pipelines
ORDER BY incoming_pipelines DESC;
