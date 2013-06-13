From: "orbitz" <orbitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixes rebar shebang, also fixes source of leveldb zip to be the canonica...
Date: Thu, 13 Jun 2013 12:30:15 +0000
Message-ID: <618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/618
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes several issues:
- Fix all shebangs because rebar tries to use /usr/bin/env
- The old github zipball URL does not always give back a zip with the same hash, changed to canonical one, hope it works
- Syntax error

---
GitHub: https://github.com/NixOS/nixpkgs/pull/618
base-commit: ed51d54610c88f1b1bf226d58735e1cd0cf4736c
