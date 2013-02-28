From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] Illumos compatible stdenv-updates
Date: Thu, 28 Feb 2013 19:10:18 +0000
Message-ID: <345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry picked from my earlier master and re-tested on stdenv-updates.

Fixes non-standard (bash) shell usage in gnupatch tests, which fixes them for ksh. Should also work on FreeBSD but untested by me.

Also updates a few packages to their latest version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/345
base-commit: 3c472d53aaa1bc11e3f927364cd0cdde0df0f50f
