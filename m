From: "Leonardo Taglialegne" <cmt.miniBill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in configuration-hackage2nix.yaml
Date: Tue, 13 Dec 2016 21:28:37 +0000
Message-ID: <21129.patch.07dc59a8537d@nixpkgs.nixlore.dev>
In-Reply-To: <21129@nixpkgs.nixlore.dev>
References: <21129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21129/commits/07dc59a8537dfb4cf7d7e2ada814396a5c58d460
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 265edae2157b..24c9c50e850a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -33,7 +33,7 @@ core-packages:
 
   # Hack: The following package is a core package of GHCJS. If we don't declare
   # it, then hackage2nix will generate a Hackage database where all dependants
-  # if this library are maked as "broken".
+  # of this library are maked as "broken".
   - ghcjs-base-0
 
 default-package-overrides:
