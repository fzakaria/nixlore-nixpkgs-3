From: "Mausimux" <56847436+Mausimux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] millennium: 3.7.0 -> 3.8.0-beta.1
Date: Sun, 20 Dec 2026 20:35:12 +0000
Message-ID: <605196.patch.5a67accc73cb@nixpkgs.nixlore.dev>
In-Reply-To: <605196@nixpkgs.nixlore.dev>
References: <605196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605196/commits/5a67accc73cb1c095b6d1f3374dab057cd640bae
X-GitHub-Login: Mausimux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220203512.mjhRfHL_1a_oP_OSmqLR-7m-uwhMOKl4TEjBvV2YA8E@z>

Diff: https://github.com/SteamClientHomebrew/Millennium/compare/v3.7.0...v3.8.0-beta.1
---
 pkgs/by-name/mi/millennium/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index 60396435ed2e..752166471e7c 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -26,11 +26,10 @@
   zstd,
   nlohmann_json,
   zlib,
-
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium";
-  version = "3.7.0";
+  version = "3.8.0-beta.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -39,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "SteamClientHomebrew";
     repo = "Millennium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W7QYDRVxsAAxHIDlwDmDrpIiS3jAGiDT52vkL9Ji1pY=";
+    hash = "sha256-VBHCtdy9jnP9fH8TEPwcfacuGjOf2BIWTgMK7CyWOKk=";
   };
 
   nativeBuildInputs = [
@@ -168,5 +167,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.DrymarchonShaun ];
     platforms = [ "x86_64-linux" ];
   };
-
 })
