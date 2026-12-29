const express = require('express');

const app = express();
const port = 3000;
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok' });
});

app.use((req, res) => {
  res.status(404).json({ error: 'Route Not Found' });
});

app.listen(port, () => {
  console.log(`API server is running on ${port}`);
});
