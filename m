From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] typo
Date: Fri, 12 Jun 2015 13:14:28 +0000
Message-ID: <8309.patch.a0c64d6acc49@nixpkgs.nixlore.dev>
In-Reply-To: <8309@nixpkgs.nixlore.dev>
References: <8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8309/commits/a0c64d6acc49f3926126dc2298940aa4ad6f7b36
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-infinite-black/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/the-infinite-black/default.nix b/pkgs/games/the-infinite-black/default.nix
index b449b14ab77f..2b52f326c165 100644
--- a/pkgs/games/the-infinite-black/default.nix
+++ b/pkgs/games/the-infinite-black/default.nix
@@ -37,7 +37,7 @@ let
         };
     };
 
-  # fills the base derivation's resource directory up with 
+  # fill the base derivation's resource directory up with 
   # the necessary library files, patch the binary, and make a caller
   # function in $out/bin
   makeConfortable = { deriv, bin, resources }:
