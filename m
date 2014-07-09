From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot initialize PostgreSQL with an empty but existing data directory
Date: Wed, 09 Jul 2014 11:16:32 +0000
Message-ID: <3221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3221
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to run PostgreSQL on a separate drive, so /var/db/postgresql already exists. However, the pre-start script only runs if the data directory doesn't exist at all, and thus PostgreSQL cannot start up without manual help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3221
