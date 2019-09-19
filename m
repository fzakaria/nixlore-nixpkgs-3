From: "Luke Clifton" <lukec@themk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.shh: mark unbroken
Date: Thu, 19 Sep 2019 08:05:02 +0000
Message-ID: <69081.patch.257eaba59322@nixpkgs.nixlore.dev>
In-Reply-To: <69081@nixpkgs.nixlore.dev>
References: <69081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69081/commits/257eaba5932270a60d581285371853d6bb64c7fd
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index c0692d975df4..ce09f1a89482 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -8899,8 +8899,6 @@ broken-packages:
   - shellish
   - shellmate
   - shellmate-extras
-  - shh
-  - shh-extras
   - shivers-cfg
   - shoap
   - shopify
