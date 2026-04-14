const express = require('express');

const app = express();
const PORT = process.env.PORT || 8080;

app.use(express.json());

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok', service: 'service-one', version: process.env.APP_VERSION || '1.0.0' });
});

app.get('/', (req, res) => {
  res.json({ message: 'Hello from service-one', env: process.env.NODE_ENV || 'development' });
});

app.get('/api/items', (req, res) => {
  res.json({
    items: [
      { id: 1, name: 'Item A' },
      { id: 2, name: 'Item B' },
    ],
  });
});

app.listen(PORT, () => {
  console.log(`service-one listening on port ${PORT}`);
});

module.exports = app;
