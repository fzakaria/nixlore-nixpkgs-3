From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yashiki: 0.15.2 -> 0.16.0
Date: Fri, 25 Dec 2026 15:40:15 +0000
Message-ID: <607263.patch.7307f00053da@nixpkgs.nixlore.dev>
In-Reply-To: <607263@nixpkgs.nixlore.dev>
References: <607263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607263/commits/7307f00053da873be9ca8f17d32e3668dc82a3f5
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/typester/yashiki/compare/yashiki-v0.15.2...yashiki-v0.16.0

Changelog: https://github.com/typester/yashiki/releases/tag/yashiki-v0.16.0
---
 pkgs/by-name/ya/yashiki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yashiki/package.nix b/pkgs/by-name/ya/yashiki/package.nix
index ded87d22567a..48d14eb1914f 100644
--- a/pkgs/by-name/ya/yashiki/package.nix
+++ b/pkgs/by-name/ya/yashiki/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yashiki";
-  version = "0.15.2";
+  version = "0.16.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "typester";
     repo = "yashiki";
     tag = "yashiki-v${finalAttrs.version}";
-    hash = "sha256-nsmUuhi0yy6x6POC4qLbMib4fxS3QRjlK6QgCiVEnyQ=";
+    hash = "sha256-Xa1sQvkJ7tWliLDVzFcAbebxGN+uL9DnkDlEK2EJrWY=";
   };
 
-  cargoHash = "sha256-3JxtsSipMbMxQO58ZLJbQVrOFFC7FoVguNpqdoL+ziQ=";
+  cargoHash = "sha256-3HU+iR0x1wTFfSj6jLFZAA1vP8gPFL5dw2lEKss6hFI=";
 
   nativeBuildInputs = [
     installShellFiles
