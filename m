From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbird: 0.85.2 -> 0.86.0
Date: Sun, 27 Dec 2026 09:51:00 +0000
Message-ID: <607975.patch.7b4b1ae5867f@nixpkgs.nixlore.dev>
In-Reply-To: <607975@nixpkgs.nixlore.dev>
References: <607975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607975/commits/7b4b1ae5867f6a74906aa05efad5a6d02ed0592e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/netbirdio/netbird/compare/v0.85.2...v0.86.0

Changelog: https://github.com/netbirdio/netbird/releases/tag/v0.86.0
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
