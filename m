From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare-signal: 0.23.0 -> 0.23.3
Date: Fri, 25 Dec 2026 10:42:11 +0000
Message-ID: <607178.patch.640127a7fe5d@nixpkgs.nixlore.dev>
In-Reply-To: <607178@nixpkgs.nixlore.dev>
References: <607178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607178/commits/640127a7fe5dca475b81337c4e4fea0329156e35
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/flare/-/compare/0.23.0...0.23.3

Changelog: https://gitlab.com/schmiddi-on-mobile/flare/-/blob/0.23.3/CHANGELOG.md
---
 pkgs/by-name/fl/flare-signal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 51a2e984df1c..0267f048ec85 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
-  version = "0.23.0";
+  version = "0.23.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -36,12 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "schmiddi-on-mobile";
     repo = "flare";
     tag = finalAttrs.version;
-    hash = "sha256-NGnF8IrqKAuWALHi35mVadU7zE+mk/cvF21ryzzLGUo=";
+    hash = "sha256-TAHCGf9nfbP7CQdGbohFjnvqzTJi44J6dhe+4R2Egfs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-JFU+AW0Ava/d4I+Sa3AaU2GQYXiShMDBmFnboHD2pRU=";
+    hash = "sha256-DocEvZXMCkbRkrJedG5bBnyFcj1hLbcmxBtUrwZoLc4=";
   };
 
   nativeBuildInputs = [
