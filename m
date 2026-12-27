From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] hdf5-fortran: 2.3.0 -> 2.3.1
Date: Sun, 27 Dec 2026 04:26:26 +0000
Message-ID: <607904.patch.378398670e06@nixpkgs.nixlore.dev>
In-Reply-To: <607904@nixpkgs.nixlore.dev>
References: <607904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607904/commits/378398670e068ddf3d5a50189bb4d2d2c3698784
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index 1f42733f6a43..ee1228e8568a 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -54,7 +54,7 @@ let
   enableStatic = stdenv.hostPlatform.isStatic;
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.3.0";
+  version = "2.3.1";
   pname =
     "hdf5"
     + lib.optionalString cppSupport "-cpp"
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "HDFGroup";
     repo = "hdf5";
     rev = finalAttrs.version;
-    hash = "sha256-0G5TOs20FxaoTsbZ/KMLp/T/b4f771j3QQmysjHZjtI=";
+    hash = "sha256-BBJbjZvOEgmk/CGgtNIf9ADMPaoD/fWyuctlxDbL+kI=";
   };
 
   __structuredAttrs = true;
