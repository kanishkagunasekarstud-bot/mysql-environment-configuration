
const connection = require('./db');

connection.query('SELECT VERSION() AS mysql_version', (err, results) => {
    if (err) {
        console.error('Query failed:', err.message);
        return;
    }

    console.log('MySQL Version:', results[0].mysql_version);
    connection.end();
});
