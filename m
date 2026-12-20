From: "Mausimux" <56847436+Mausimux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] millennium: 3.7.0 -> 3.8.0
Date: Sun, 20 Dec 2026 20:35:12 +0000
Message-ID: <605196.patch.e4e34e5e7544@nixpkgs.nixlore.dev>
In-Reply-To: <605196@nixpkgs.nixlore.dev>
References: <605196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605196/commits/e4e34e5e7544947fc156bd04e854b527f26459ea
X-GitHub-Login: Mausimux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SteamClientHomebrew/Millennium/compare/v3.7.0...v3.8.0
---
 pkgs/by-name/mi/millennium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index 60396435ed2e..6d7835183ceb 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -30,7 +30,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium";
-  version = "3.7.0";
+  version = "3.8.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "SteamClientHomebrew";
     repo = "Millennium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W7QYDRVxsAAxHIDlwDmDrpIiS3jAGiDT52vkL9Ji1pY=";
+    hash = "sha256-SOkDlY1MXYbGr9AWO0iB3zcxl4SJ6w4A8kuIazCVMMY=";
   };
 
   nativeBuildInputs = [
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-HrgEEmrBjirAkOv6v2qe3XWsNlNuCUOTbOkUfUuCRP4=";
+    outputHash = "sha256-ompgpa7qZZ/bptjXjPienQ+vLhVl6KcZc7csgLDCoCA=";
   };
 
   cargoRoot = "src/instrumentation/loopback";
