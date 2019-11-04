From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "stdenv/check-meta: getEnv if the attribute is unset"
Date: Mon, 04 Nov 2019 00:50:23 +0000
Message-ID: <72752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72752
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#72376
Fixes: #72754

That broke nix-review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72752
base-commit: 3376fd9f430b63a860d2f07da38979bfd0ea51c4
