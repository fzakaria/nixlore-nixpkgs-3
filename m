From: "Paul Hendry" <paul@pshendry.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio: 0.12.28 -> 0.12.29
Date: Sat, 09 Apr 2016 22:41:11 +0000
Message-ID: <14565.patch.1a12f9145a9b@nixpkgs.nixlore.dev>
In-Reply-To: <14565@nixpkgs.nixlore.dev>
References: <14565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14565/commits/1a12f9145a9b2fdfbb55faacada4620cf4cc05d5
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 3118c3fffb1b..c057ec51249b 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "0.12.28";
+  version = "0.12.29";
 
   fetch = callPackage ./fetch.nix { username = username; password = password; };
   arch = if stdenv.system == "x86_64-linux" then "x64"
