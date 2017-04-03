From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: Export haskellSrc2nix and hackage2nix
Date: Mon, 03 Apr 2017 11:58:37 +0000
Message-ID: <24591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24591
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows using a different haskell package set to generate the nix
expressions (during eval time) than the one used to actually build the
package (at build time).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24591
base-commit: e9a636648c94cf22b869414604d913ca06fef766
