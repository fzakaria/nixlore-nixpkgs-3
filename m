From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mcomix: add sqlite3 dependency
Date: Thu, 10 Jul 2014 08:07:34 +0000
Message-ID: <3224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3224
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds sqlite3 dep to the mcomix comic viewer. SQLite isn't needed to build and run mcomix but without it the library feature won't work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3224
base-commit: 0114a972c7411edb90af2ecc7a240386ca6834a6
