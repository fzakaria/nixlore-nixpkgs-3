From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: 3.14.3 -> 3.14.5
Date: Sun, 27 Dec 2026 03:43:43 +0000
Message-ID: <607883.patch.a049ad5a48c3@nixpkgs.nixlore.dev>
In-Reply-To: <607883@nixpkgs.nixlore.dev>
References: <607883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607883/commits/a049ad5a48c39c09ef6831a2e0262c247ac02269
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/source/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 33194c3dc16f..519b3ed2ea19 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -23,7 +23,7 @@
 }:
 
 let
-  version = "3.14.3";
+  version = "3.14.5";
 
   tools = callPackage ../../flutter/engine/tools.nix { inherit (stdenv) hostPlatform buildPlatform; };
 
@@ -76,7 +76,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-63wZxKpWLKqwtle+zOr/T/y3FfODWIWjA6aCCabH/Nw=";
+    outputHash = "sha256-ZBD8jDWetr6+fXJnHsETAClizWCRIpRqw4NIryR9vYc=";
 
     buildCommand = ''
       mkdir source
