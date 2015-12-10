From: "rvlander" <rvlander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgres-bdr (WIP)
Date: Thu, 10 Dec 2015 20:06:59 +0000
Message-ID: <11612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11612
X-GitHub-Login: rvlander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a WIP. Please do _NOT_ merge.
Posgresql BDR aims at providing multi-master logical replication capabilities to Postgres.

This expression is a draft. Beeing a beginner at writing nix expressions, I want to make sure I am on the right path.

TODO list:
- [x] make a expression that builds for the most recent version of Postgres + BDR
- [ ] test the resulting build
- [ ] add meta data (getting weird error when trying to add them)
- [ ] try to build BDR world
- [ ] support older versions of Postgres schema

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11612
base-commit: a60895a9caf651cf361a9467a257d450bb8b7255
