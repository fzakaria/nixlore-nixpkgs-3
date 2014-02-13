From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql module: Use the default superuser username
Date: Thu, 13 Feb 2014 18:54:55 +0000
Message-ID: <1742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1742
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostgreSQL defaults to having 'postgres' as the superuser. NixOS should
use this default name to provide a less surprising result to people who
enable services.postgres.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1742
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
