From: "Vanessa McHale" <tmchale@wisc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] tweet-hs
Date: Sat, 01 Apr 2017 01:15:12 +0000
Message-ID: <24518.patch.25ff8f822584@nixpkgs.nixlore.dev>
In-Reply-To: <24518@nixpkgs.nixlore.dev>
References: <24518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24518/commits/25ff8f822584509df3139c515bdaec995728005c
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42de4fd80e1d..53bed88f5825 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5204,6 +5204,8 @@ with pkgs;
 
   all-cabal-hashes = callPackage ../data/misc/hackage/default.nix { };
 
+  # tweet-hs = haskellPackages.callPackage ../tools/networking/tweet-hs/default.nix { };
+
   purescript = haskell.lib.justStaticExecutables haskellPackages.purescript;
 
   inherit (ocamlPackages) haxe;
