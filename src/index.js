const express = require('express');
const pool = require('./db');

const app = express();
const port = 3000;
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok' });
});

app.use((req, res) => {
  res.status(404).json({ error: 'Route Not Found' });
});

app.listen(port, () => {
  pool.query('SELECT 1 AS connection_test')
    .then(([rows]) => {
      console.log('Database connection successful', rows[0].connection_test);
    })
    .catch((error) => {
      console.error('Error connecting to database:', error.message);
    });
});
