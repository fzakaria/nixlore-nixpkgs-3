From: "cr0n" <cr0n@cypherpunks.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/57] necesse-server: 1.4.0-27112537 -> 1.4.1-27470417
Date: Sat, 26 Dec 2026 21:42:30 +0000
Message-ID: <607782.patch.955ac853c906@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/955ac853c906bb2d76a26964a10d88654d515db2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35d08dc03996459eb96287c893500ee28a175633)
---
 pkgs/by-name/ne/necesse-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/necesse-server/package.nix b/pkgs/by-name/ne/necesse-server/package.nix
index 520e4f2dd9e6..dce13461166f 100644
--- a/pkgs/by-name/ne/necesse-server/package.nix
+++ b/pkgs/by-name/ne/necesse-server/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "1.4.0-27112537";
+  version = "1.4.1-27470417";
   urlVersion = lib.replaceStrings [ "." ] [ "-" ] version;
 
 in
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation {
 
   src = fetchzip {
     url = "https://necessegame.com/server/download/necesse-server-linux64-${urlVersion}.zip";
-    hash = "sha256-0/j9UlTeNKPgTNrLK+NX4l7lmTAE5QOTBCfJpoqa/Zk=";
+    hash = "sha256-XEU14GZyYf+FusNU+39W25U2ZVpBuUMekPByRW4y/LM=";
   };
 
   # removing packaged jre since we use our own
