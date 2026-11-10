From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird-combined: 0.85.2 -> 0.86.0
Date: Tue, 10 Nov 2026 14:49:32 +0000
Message-ID: <586160.patch.c8e461fb5d29@nixpkgs.nixlore.dev>
In-Reply-To: <586160@nixpkgs.nixlore.dev>
References: <586160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586160/commits/c8e461fb5d293557a879987a8467fbfe38623adb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 0fee053b052a..f2ea3c9cbbc6 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -78,7 +78,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "netbird-${componentName}";
-  version = "0.85.2";
+  version = "0.86.0";
 
   __structuredAttrs = true;
 
@@ -86,7 +86,7 @@ buildGoModule (finalAttrs: {
     owner = "netbirdio";
     repo = "netbird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XNaP3e31k7KJhheHUU0s37l9INj3FRqK+N19H1hEYL8=";
+    hash = "sha256-wfR/Ui46StjZ8DLpThefM+EBe8lmXhSbIh9bMD/CBcI=";
   };
 
   overrideModAttrs = final: prev: {
