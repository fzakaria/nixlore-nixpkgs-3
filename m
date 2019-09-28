From: "Nicolas Mattia" <nicolas@nmattia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] niv: mark as not broken
Date: Sat, 28 Sep 2019 18:12:48 +0000
Message-ID: <69886.patch.3867b4574515@nixpkgs.nixlore.dev>
In-Reply-To: <69886@nixpkgs.nixlore.dev>
References: <69886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69886/commits/3867b4574515deeb107233f5100e6b7a6e77d74b
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`niv` used to depend on the broken `github`. The dependency was removed
and `niv` builds fine.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 0c92abbd0a2d..e1ae29382824 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -7461,7 +7461,6 @@ broken-packages:
   - Ninjas
   - nirum
   - nitro
-  - niv
   - nixfromnpm
   - nkjp
   - nlp-scores
