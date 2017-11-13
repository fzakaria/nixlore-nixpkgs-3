From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: mysql ensureUsers should allow hostname
Date: Mon, 13 Nov 2017 07:32:33 +0000
Message-ID: <31592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31592
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

services.mysql.ensureUsers forces all users to "localhost", which is not particularly useful.  Adding an option to specify the hostname would be infinitely more useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31592
