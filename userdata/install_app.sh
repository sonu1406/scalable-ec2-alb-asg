#!/bin/bash
set -euxo pipefail

dnf -y update || yum -y update

# Install Node + Git
if command -v dnf >/dev/null 2>&1; then
  dnf -y install nodejs git
else
  amazon-linux-extras install -y nodejs14
  yum -y install git
fi

mkdir -p /opt/webapp
cd /opt/webapp

# Build app directly on instance (simple for beginners)
cat > server.js <<'EON'
const express = require("express");
const os = require("os");
const app = express();
app.get("/", (req,res)=>res.send(`Hello from ${os.hostname()} @ ${new Date().toISOString()}`));
app.get("/health", (req,res)=>res.status(200).send("ok"));
app.listen(3000, ()=>console.log("up"));
EON

cat > package.json <<'EON'
{ "name":"webapp","version":"1.0.0","main":"server.js","scripts":{"start":"node server.js"},"dependencies":{"express":"^4.19.2"} }
EON

npm install

cat > /etc/systemd/system/webapp.service <<'EON'
[Unit]
Description=Simple Node Web App
After=network.target

[Service]
WorkingDirectory=/opt/webapp
ExecStart=/usr/bin/node /opt/webapp/server.js
Restart=always
Environment=PORT=3000

[Install]
WantedBy=multi-user.target
EON

systemctl daemon-reload
systemctl enable webapp
systemctl start webapp
