const express = require("express");
const cors = require("cors");
const app = express();
const port = 3000;

app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(cors());

// Temporary in-memory storage
let dataStore = [];

// Get all data
app.get("/api/data", (req, res) => {
  res.json({
    message: "Success",
    count: dataStore.length,
    data: dataStore,
  });
});

// Save form data
app.post("/api/data", (req, res) => {
  const newData = req.body;

  // Add timestamp
  const record = {
    ...newData,
    savedAt: new Date().toISOString(),
  };

  dataStore.push(record);

  res.status(201).json({
    message: "Data saved",
    data: record,
  });
});

app.listen(port, () => {
  console.log(`Server running at http://localhost:${port}`);
});
