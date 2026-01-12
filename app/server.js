const express = require("express");
const os = require("os");
const path = require("path");

const app = express();
app.use(express.static(path.join(__dirname, "public")));

app.get("/health", (req, res) => res.status(200).send("ok"));

app.get("/api/info", (req, res) => {
  res.json({
    service: "scalable-webapp",
    hostname: os.hostname(),
    time: new Date().toISOString()
  });
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`Listening on ${port}`));
