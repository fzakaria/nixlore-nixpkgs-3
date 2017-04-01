From: "Vanessa McHale" <tmchale@wisc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] tweet-hs added
Date: Sat, 01 Apr 2017 01:15:11 +0000
Message-ID: <24518.patch.1fb390a6a34b@nixpkgs.nixlore.dev>
In-Reply-To: <24518@nixpkgs.nixlore.dev>
References: <24518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24518/commits/1fb390a6a34b36cad27ab22519cb416d21631d8c
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77d17f7a597c..6a33b712840e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5204,9 +5204,7 @@ with pkgs;
 
   all-cabal-hashes = callPackage ../data/misc/hackage/default.nix { };
 
-  tweet-hs = haskell.lib.justStaticExecutables haskellPackages.tweet-hs; # haskellPackages.callPackage ../tools/networking/tweet-hs/default.nix { };
-
-  madlang = haskell.lib.justStaticExecutables haskellPackages.madlang; # haskellPackages.callPackage ../tools/networking/tweet-hs/default.nix { };
+  tweet-hs = haskell.lib.justStaticExecutables haskellPackages.tweet-hs; 
 
   purescript = haskell.lib.justStaticExecutables haskellPackages.purescript;
 
