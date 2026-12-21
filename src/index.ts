import express = require('express');

const app = express()
const port = 3000

app.get('/health', (_request, response) => {
    response.status(200).json({ status: 'OK' });
});

app.use((_request, response) => {
    response.status(404).json({ error: 'Route not found'});
});

app.listen(port, () => {
    console.log('API server is listening on port', port);
});