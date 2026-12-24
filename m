From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5: 2.3.0 -> 2.3.1
Date: Thu, 24 Dec 2026 12:52:45 +0000
Message-ID: <606899.patch.7492b22f2573@nixpkgs.nixlore.dev>
In-Reply-To: <606899@nixpkgs.nixlore.dev>
References: <606899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606899/commits/7492b22f2573ecc0a1cdb3cfae3da8bd1c076a84
X-GitHub-Login: markuskowa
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
