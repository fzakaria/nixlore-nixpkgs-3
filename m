From: "DrymarchonShaun" <40149778+drymarchonshaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] millennium: 3.7.0 -> 3.8.0
Date: Mon, 21 Dec 2026 04:46:37 +0000
Message-ID: <605340.patch.01a56abed88b@nixpkgs.nixlore.dev>
In-Reply-To: <605340@nixpkgs.nixlore.dev>
References: <605340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605340/commits/01a56abed88b84fd5f147d8f9f2f5a88fedd73be
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/millennium/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index 422d1e2223b6..7247ecce9f04 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -12,7 +12,6 @@
   lib,
   stdenvNoCC,
   stdenv,
-  pkgsi686Linux,
   libx11,
   libxi,
   libxtst,
@@ -30,7 +29,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium";
-  version = "3.7.0";
+  version = "3.8.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -39,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "SteamClientHomebrew";
     repo = "Millennium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W7QYDRVxsAAxHIDlwDmDrpIiS3jAGiDT52vkL9Ji1pY=";
+    hash = "sha256-SOkDlY1MXYbGr9AWO0iB3zcxl4SJ6w4A8kuIazCVMMY=";
   };
 
   nativeBuildInputs = [
