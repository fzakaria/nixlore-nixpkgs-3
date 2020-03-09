From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rainicorn: remove broken package that has been abandoned upstream
Date: Mon, 09 Mar 2020 22:00:22 +0000
Message-ID: <82190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82190
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project is dead, with the last commit being in 2016:
https://github.com/RustDT/Rainicorn

This no longer builds in NixPkgs, and has been marked as broken for a very long
time. Since the package is not maintained and is dead upstream, let's delete.

Related:
ZHF: #80379
Rust upgrades: #79975

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82190
base-commit: 04d6123309fa5f89b436472d7b4fd418f8c3106f
