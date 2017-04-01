From: "Vanessa McHale" <tmchale@wisc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] added madlang
Date: Sat, 01 Apr 2017 01:15:15 +0000
Message-ID: <24518.patch.227d3009921c@nixpkgs.nixlore.dev>
In-Reply-To: <24518@nixpkgs.nixlore.dev>
References: <24518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24518/commits/227d3009921cf5c537d08624c8ab261bbb7fa96a
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a33b712840e..016d6b1bee9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5206,6 +5206,8 @@ with pkgs;
 
   tweet-hs = haskell.lib.justStaticExecutables haskellPackages.tweet-hs; 
 
+  madlang = haskell.lib.justStaticExecutables haskellPackages.madlang; 
+
   purescript = haskell.lib.justStaticExecutables haskellPackages.purescript;
 
   inherit (ocamlPackages) haxe;
