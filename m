From: "Brancen Gregory" <brancengregory@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arf: 0.7.2 -> 0.7.3
Date: Mon, 14 Dec 2026 17:02:46 +0000
Message-ID: <602398.patch.b3ef7ec4e68d@nixpkgs.nixlore.dev>
In-Reply-To: <602398@nixpkgs.nixlore.dev>
References: <602398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602398/commits/b3ef7ec4e68d72ab84acf3831b4c168f4cbff21b
X-GitHub-Login: brancengregory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eitsupi/arf/releases/tag/v0.7.3
---
 pkgs/by-name/ar/arf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
index 6ca92605ce97..5cabad2e5aa1 100644
--- a/pkgs/by-name/ar/arf/package.nix
+++ b/pkgs/by-name/ar/arf/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arf";
-  version = "0.7.2";
+  version = "0.7.3";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "eitsupi";
     repo = "arf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zrS9CabsxCBRHGW/DscM8T+0yYRcIAQDSuDc+sbxiB0=";
+    hash = "sha256-aAdBvIYoo8bTUuf118pMKdNO6G7yh6kBRn/lOuuHFs8=";
   };
 
-  cargoHash = "sha256-ZF1MbluiYu4X3q2HRCcqS40fJiJjU3nlP/EFjSVH41g=";
+  cargoHash = "sha256-MPLUSmpGXH2kat9CP/wWu8L3U/dUP4Xu+n9N445yKnA=";
 
   # Some tests spawn `/usr/bin/env` to relaunch arf with modified environment,
   # which does not exist inside the build sandbox.
