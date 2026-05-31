const mysql = require('mysql2');

const connection = mysql.createPool({
    host: 'localhost',
    user: 'root',      
    password: '',      
    database: 'proje_odevi_db' 
});

module.exports = connection.promise();