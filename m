From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] all-packages.nix: bump default version of 'bison' from 2.5 to 2.6
Date: Sun, 17 Feb 2013 22:56:47 +0000
Message-ID: <321.patch.e23e934bbc80@nixpkgs.nixlore.dev>
In-Reply-To: <321@nixpkgs.nixlore.dev>
References: <321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321/commits/e23e934bbc8035b8084aa8bc272177307cf9ddb1
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7f5de01c631..8b4c5f62e541 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2867,7 +2867,7 @@ let
     cross = assert crossSystem != null; crossSystem;
   });
 
-  bison = bison25;
+  bison = bison26;
 
   bison1875 = callPackage ../development/tools/parsing/bison/bison-1.875.nix { };
 
