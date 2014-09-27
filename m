From: "tolbrino" <tolbrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: use configured port when invoking psql
Date: Sat, 27 Sep 2014 12:39:14 +0000
Message-ID: <4294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4294
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the port psql would always try to connect to PostgreSQL through the default port, even though another one is used. This leads to the service timing out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4294
base-commit: 273aa589d21076f3e9116d14774076232996b821
