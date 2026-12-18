From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbird: 0.85.1 -> 0.85.2
Date: Fri, 18 Dec 2026 09:24:08 +0000
Message-ID: <604122.patch.76cd271ba5f2@nixpkgs.nixlore.dev>
In-Reply-To: <604122@nixpkgs.nixlore.dev>
References: <604122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604122/commits/76cd271ba5f2ebad358df802a1ca90b50c8180ea
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/netbirdio/netbird/compare/v0.85.1...v0.85.2

Changelog: https://github.com/netbirdio/netbird/releases/tag/v0.85.2
---
 pkgs/by-name/ne/netbird/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 53fa73dfa84e..0fee053b052a 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -78,7 +78,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "netbird-${componentName}";
-  version = "0.85.1";
+  version = "0.85.2";
 
   __structuredAttrs = true;
 
@@ -86,7 +86,7 @@ buildGoModule (finalAttrs: {
     owner = "netbirdio";
     repo = "netbird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2YULryoX6N0mqUV6hGZ2ThXb/0i4RPntmjA27CbihCU=";
+    hash = "sha256-XNaP3e31k7KJhheHUU0s37l9INj3FRqK+N19H1hEYL8=";
   };
 
   overrideModAttrs = final: prev: {
