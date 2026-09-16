require("dotenv").config();

const express = require("express");
const mysql = require("mysql2");
const app = express();
const port = 3000;

const pool = mysql.createPool({
  host: process.env.host,
  user: process.env.user,
  password: process.env.password,
  database: process.env.database,
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
});



app.use(express.json());

app.post("/create-recipe", (req, res) => {
  const json = req.body;
// validation
   if (!json.name || !json.category || !json.prep_time) {
    res.status(400).json({
      message: "You need to provide name, category and prep_time"
    });
    return;
  }

  const sql = "INSERT INTO recipes (name, category, prep_time) VALUES (?, ?, ?)";

  pool.query(sql, [json.name, json.category, json.prep_time], (err, result) => {
    if (err) {
      console.error("Error inserting user:", err.message);
      return res.status(500).json({ error: "Database Error" });
    }

    res.status(201).json({
      id: result.insertId,
      message: `Recipe ${json.name} created successfully`,
    });
  });
});





//get request
app.get("/recipes", (req, res) => {
 
  const sql = "SELECT * FROM recipes";

  //run the query
  pool.query(sql, (err, results) => {
    if (err) {
      console.error("Error fetching users:", err.message);
      return res.status(500).json({ error: "Database Error" });
    }
    //successful get request
    res.status(200).json(results);
  });
});


// changes previous recipe in the database
app.put("/recipes/:id", async (req, res) => {
  const json = req.body;
  const id = req.params.id;

  await pool.promise()
    .query(
      "UPDATE recipes SET name = ?, category = ?, prep_time = ? WHERE id = ?",
      [json.name, json.category, json.prep_time, id]
    );

  res.status(204).send();
});

app.use((err, req, res, next) => {
  res.status(500).send(err.message);
  next();
});

app.listen(port, () => {
  console.log(`Server really is now running on port ${port}`);
});