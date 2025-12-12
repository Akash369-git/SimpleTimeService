const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

// Main endpoint - return timestamp & client IP
app.get('/', (req, res) => {
  const clientIp = req.headers['x-forwarded-for']?.split(',')[0] ||
                   req.ip;

  res.json({
    timestamp: new Date().toISOString(),
    ip: clientIp
  });
});

// Health check
app.get('/health', (req, res) => {
  res.json({ status: 'healthy' });
});

// Start server
app.listen(PORT, () => {
  console.log(`SimpleTimeService running on port ${PORT}`);
});
