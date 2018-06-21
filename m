From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quassel fails to build with Qt 5.11
Date: Thu, 21 Jun 2018 22:13:35 +0000
Message-ID: <42352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42352
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Quassel fails to build with Qt 5.11. A fix has been [committed upstream](https://github.com/quassel/quassel/commit/92f4dca367c3a6f0536a1e0f3fbb44bb6ed4da62), but it has not been backported to the release branch, and even then quassel has very infrequent releases, so it will likely be a while before the fix is released.

We can either apply the patch in nixpkgs, or build with Qt 5.9 for now.

cc @phreedom @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42352
