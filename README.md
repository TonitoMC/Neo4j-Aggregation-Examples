# Iran Oil Network - Neo4j Aggregations

[![Demo Video](https://img.youtube.com/vi/-Ya-vKCpIR4/maxresdefault.jpg)](https://youtu.be/-Ya-vKCpIR4)

Showcases three Neo4j aggregation functions — `count()`, `collect()`, and `size()` — through a graph model of Iran's oil industry. Includes a slide deck and a live dashboard.

## Structure

```
.
├── presentacion.html      # Slide deck (open in browser, navigate with arrow keys)
├── cypher/
│   ├── seed.cypher        # Creates all nodes and relationships
│   └── queries.cypher     # The three aggregation queries from the presentation
├── backend/
│   ├── server.js          # Express API + serves frontend
│   ├── .env               # Neo4j connection credentials
│   └── package.json
├── frontend/
│   └── index.html         # Khamenei's oil dashboard
└── package.json           # Root — just runs `npm start`
```

## Setup

1. Load the seed data into your Neo4j instance by pasting `cypher/seed.cypher` into Neo4j Browser.

2. Install and run:

```bash
cd backend && npm install && cd ..
npm start
```

3. Open `http://localhost:8080` for the dashboard, or open `presentacion.html` directly for the slides.

## Graph Model

- **Region** — producing provinces
- **OilField** `-[:LOCATED_IN]->` **Region**
- **Refinery** `-[:PROCESSES_FROM]->` **OilField**
- **Pipeline** `-[:CONNECTS]->` **Refinery**
- **Worker** `-[:WORKS_AT]->` **Refinery** or `-[:ASSIGNED_TO]->` **OilField**
