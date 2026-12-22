const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

app.get('/health', (req, res) => {
  res.json({ status: 'ok', service: 'tech-lab-api' });
});

app.listen(PORT, () => {
  console.log(`API listening on port ${PORT}`);
});
