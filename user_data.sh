#!/bin/bash

set -euxo pipefail

apt-get update -y

DEBIAN_FRONTEND=noninteractive apt-get install -y apache2

systemctl enable apache2
systemctl start apache2

cat > /var/www/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>Terraform Capstone Project</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eaf2f8;
            text-align: center;
            padding: 80px;
        }
        h1 {
            color: #1a5276;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 12px;
            max-width: 700px;
            margin: auto;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Terraform EC2 Web Server</h1>
        <h2>Apache Successfully Installed!</h2>
        <p>Deployed using Infrastructure as Code.</p>
        <p>AWS | Terraform | Linux | Apache</p>
    </div>
</body>
</html>
HTML
