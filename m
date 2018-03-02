From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.callCabal2nix: Depend on the expression.
Date: Fri, 02 Mar 2018 14:39:57 +0000
Message-ID: <36216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36216
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that as long as the package derivation is alive, its nix
expressions do not need to be regenerated.

Fixes #36190.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36216
base-commit: 336eb53f727820e5081a48715f040d8db4e3c367
