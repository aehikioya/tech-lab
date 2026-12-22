const express = require('express');
const fs = require('fs');
const path = require('path');
const YAML = require('yaml');
const swaggerUi = require('swagger-ui-express');

const app = express();
const PORT = process.env.PORT || 3000;

const spec = YAML.parse(fs.readFileSync(path.join(__dirname, 'openapi.yaml'), 'utf8'));
app.use('/docs', swaggerUi.serve, swaggerUi.setup(spec));

app.get('/health', (req, res) => {
  res.json({ status: 'ok', service: 'tech-lab-api' });
});

app.listen(PORT, () => {
  console.log(`API listening on port ${PORT}`);
});
