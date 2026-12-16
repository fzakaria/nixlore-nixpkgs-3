From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noise-repellent: 0.4.1 -> 0.5.0
Date: Wed, 16 Dec 2026 17:59:37 +0000
Message-ID: <603311.patch.2fd20723b216@nixpkgs.nixlore.dev>
In-Reply-To: <603311@nixpkgs.nixlore.dev>
References: <603311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603311/commits/2fd20723b216c9ef15f371fdb9592e7481545b3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspecbleach/package.nix   | 4 ++--
 pkgs/by-name/no/noise-repellent/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libspecbleach/package.nix b/pkgs/by-name/li/libspecbleach/package.nix
index 207e33d16443..b1907b94b132 100644
--- a/pkgs/by-name/li/libspecbleach/package.nix
+++ b/pkgs/by-name/li/libspecbleach/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Must track the version pinned by noise-repellent's CMakeLists.txt.
   # Updated together with noise-repellent via its update.sh.
   # nixpkgs-update: no auto update
-  version = "0.4.1";
+  version = "0.5.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lucianodato";
     repo = "libspecbleach";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rZdlrsTeVNZ6hzUBe57fWx4NqQYL/MdVUiYmQUDeoJQ=";
+    hash = "sha256-B4zHhNJzT1hXBfZiGLfM5xn+N9/7KA2HlcEJRoWhX/M=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/no/noise-repellent/package.nix b/pkgs/by-name/no/noise-repellent/package.nix
index f650a7806aba..01bf6d1f996f 100644
--- a/pkgs/by-name/no/noise-repellent/package.nix
+++ b/pkgs/by-name/no/noise-repellent/package.nix
@@ -18,7 +18,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "noise-repellent";
-  version = "0.4.1";
+  version = "0.5.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lucianodato";
     repo = "noise-repellent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cv2eqY4x5Nj2nFVKTYwY1mYCkv5/icM2cGw4cN225ug=";
+    hash = "sha256-KZ4MZE/1CjBIMRDh0THz11yhXSr2KA8eJTmYo068Tog=";
   };
 
   nativeBuildInputs = [
