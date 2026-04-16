import 'dotenv/config';
import { fileURLToPath } from 'url';
import { dirname, join } from 'path';
import express from 'express';
import cors from 'cors';
import neo4j from 'neo4j-driver';

const __dirname = dirname(fileURLToPath(import.meta.url));

const app = express();
app.use(cors());
app.use(express.static(join(__dirname, '..', 'frontend')));

const driver = neo4j.driver(
  process.env.NEO4J_URI,
  neo4j.auth.basic(process.env.NEO4J_USERNAME, process.env.NEO4J_PASSWORD)
);
const db = process.env.NEO4J_DATABASE;

async function run(cypher) {
  const session = driver.session({ database: db });
  try {
    const result = await session.run(cypher);
    return result.records.map(r => {
      const obj = {};
      r.keys.forEach(k => {
        const v = r.get(k);
        obj[k] = typeof v?.toNumber === 'function' ? v.toNumber() : v;
      });
      return obj;
    });
  } finally {
    await session.close();
  }
}

// Staff count per refinery
app.get('/api/staff', async (_req, res) => {
  try {
    const rows = await run(`
      MATCH (r:Refinery)<-[:WORKS_AT]-(w:Worker)
      RETURN r.name AS refinery, count(w) AS active_staff
      ORDER BY active_staff DESC
    `);
    res.json(rows);
  } catch (e) {
    res.status(500).json({ error: e.message });
  }
});

// Oil fields per region
app.get('/api/fields', async (_req, res) => {
  try {
    const rows = await run(`
      MATCH (f:OilField)-[:LOCATED_IN]->(r:Region)
      RETURN r.name AS region,
             collect(f.name) AS fields,
             sum(f.daily_production) AS total_barrels
      ORDER BY total_barrels DESC
    `);
    res.json(rows);
  } catch (e) {
    res.status(500).json({ error: e.message });
  }
});

// Pipeline connectivity per refinery
app.get('/api/pipelines', async (_req, res) => {
  try {
    const rows = await run(`
      MATCH (r:Refinery)<-[:CONNECTS]-(p:Pipeline)
      WITH r, collect(p.name) AS pipelines
      RETURN r.name AS refinery, pipelines, size(pipelines) AS incoming_pipelines
      ORDER BY incoming_pipelines DESC
    `);
    res.json(rows);
  } catch (e) {
    res.status(500).json({ error: e.message });
  }
});

// Full graph for visualization
app.get('/api/graph', async (_req, res) => {
  try {
    const rows = await run(`
      MATCH (n)
      OPTIONAL MATCH (n)-[rel]->(m)
      RETURN labels(n)[0] AS fromLabel, n.name AS fromName,
             type(rel) AS relType,
             labels(m)[0] AS toLabel, m.name AS toName
    `);
    res.json(rows);
  } catch (e) {
    res.status(500).json({ error: e.message });
  }
});

const PORT = process.env.PORT || 8080;
app.listen(PORT, () => console.log(`Backend running on http://localhost:${PORT}`));
