From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vicinae: 0.31.2 -> 0.31.3
Date: Mon, 28 Dec 2026 23:49:57 +0000
Message-ID: <608733.patch.145a2a5e7d84@nixpkgs.nixlore.dev>
In-Reply-To: <608733@nixpkgs.nixlore.dev>
References: <608733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608733/commits/145a2a5e7d8498c1033e603518c40504ea732db1
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vicinaehq/vicinae/compare/v0.31.2...v0.31.3
Changelog: https://github.com/vicinaehq/vicinae/releases/tag/v0.31.3
---
 pkgs/by-name/vi/vicinae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index d77d6688597f..d3a76f84cc0d 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.31.2";
+  version = "0.31.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UXRHfW7u8B0guKSHSnLh1k+veXP5jfmI0mKd8jGmSsg=";
+    hash = "sha256-ZjK7Fde4rCV82Fr5yZdCB4JzyuDIJG/0XP4Yl9AWEOA=";
   };
 
   apiDeps = fetchNpmDeps {
