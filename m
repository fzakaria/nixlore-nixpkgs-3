From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nezha-theme-user: 2.7.0 -> 2.7.2
Date: Sun, 06 Dec 2026 06:03:05 +0000
Message-ID: <598215.patch.a06391c29e29@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/a06391c29e29e68de46d6dbdbf89dddaca807c22
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Helium
---
 pkgs/by-name/ne/nezha-theme-user/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-user/package.nix b/pkgs/by-name/ne/nezha-theme-user/package.nix
index 6b0bf5d8f9d5..9fd1d2c7c953 100644
--- a/pkgs/by-name/ne/nezha-theme-user/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-user/package.nix
@@ -13,13 +13,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-user";
-  version = "2.7.0";
+  version = "2.7.2";
 
   src = fetchFromGitHub {
-    owner = "hamster1963";
+    owner = "naiba-forks";
     repo = "nezha-dash-v2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ECunE/tW83Ndp953SPiuZ5o8CozcI1GccgF8bhS1xtY=";
+    hash = "sha256-iKZrSViQ0HSpREoJv3bhO1zg4egGOacjWT+xoqxV0bA=";
   };
 
   postPatch = ''
@@ -54,8 +54,8 @@ buildNpmPackage (finalAttrs: {
 
   meta = {
     description = "Nezha monitoring user frontend based on next.js";
-    changelog = "https://github.com/hamster1963/nezha-dash-v2/releases/tag/v${finalAttrs.version}";
-    homepage = "https://github.com/hamster1963/nezha-dash-v2";
+    changelog = "https://github.com/naiba-forks/nezha-dash-v2/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/naiba-forks/nezha-dash-v2";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ moraxyc ];
   };
