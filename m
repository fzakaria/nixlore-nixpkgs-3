From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bunny: 0.25.0 -> 0.25.1
Date: Sat, 02 Jan 2027 15:17:58 +0000
Message-ID: <610653.patch.a4aad4af8e64@nixpkgs.nixlore.dev>
In-Reply-To: <610653@nixpkgs.nixlore.dev>
References: <610653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610653/commits/a4aad4af8e6480eada0d9417f4af303f7d5b7c31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bunny/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bunny/package.nix b/pkgs/by-name/bu/bunny/package.nix
index 8155b6399c34..88c17705d3f7 100644
--- a/pkgs/by-name/bu/bunny/package.nix
+++ b/pkgs/by-name/bu/bunny/package.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "bunny";
-  version = "0.25.0";
+  version = "0.25.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "BunnyWay";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RyiIm4s9qI4v3qxbHV705v24X9wunaoHbVZhh0L5Xls=";
+    hash = "sha256-48N9ltm0OlqQzLvWbsUuOeLi31WkS5Y8Zy1BrPFKTAY=";
   };
 
   node_modules = stdenv.mkDerivation {
