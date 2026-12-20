const { loadConfig } = require('./config');

function start() {
  const cfg = loadConfig();
  console.log('starting service with', cfg.apiBase);
  console.error('failed to reach upstream');
}

module.exports = { start };
