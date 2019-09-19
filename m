From: "Luke Clifton" <lukec@themk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.shh: mark not broken
Date: Thu, 19 Sep 2019 11:12:28 +0000
Message-ID: <69091.patch.79a38b88e404@nixpkgs.nixlore.dev>
In-Reply-To: <69091@nixpkgs.nixlore.dev>
References: <69091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69091/commits/79a38b88e404cab8e0c1a6496ce1e5a2c13337a1
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index dcfc40ef5ed1..06f40b6a3b0d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -8905,8 +8905,6 @@ broken-packages:
   - shellish
   - shellmate
   - shellmate-extras
-  - shh
-  - shh-extras
   - shivers-cfg
   - shoap
   - shopify
