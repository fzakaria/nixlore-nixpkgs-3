From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vttest: 20251205 -> 20261208
Date: Tue, 29 Dec 2026 01:49:34 +0000
Message-ID: <608772.patch.28bdd877bd87@nixpkgs.nixlore.dev>
In-Reply-To: <608772@nixpkgs.nixlore.dev>
References: <608772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608772/commits/28bdd877bd87bd44b565f87ad7f4a6d654aa53ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vttest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vttest/package.nix b/pkgs/by-name/vt/vttest/package.nix
index 0ca3dca699fa..9b275d6b5f85 100644
--- a/pkgs/by-name/vt/vttest/package.nix
+++ b/pkgs/by-name/vt/vttest/package.nix
@@ -6,14 +6,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vttest";
-  version = "20251205";
+  version = "20261208";
 
   src = fetchurl {
     urls = [
       "https://invisible-mirror.net/archives/vttest/vttest-${finalAttrs.version}.tgz"
       "https://invisible-island.net/archives/vttest/vttest-${finalAttrs.version}.tgz"
     ];
-    sha256 = "sha256-zWiG+a7+aj9sVm+mEnGlVxCQGnGEnGML9TdqqYS/d8w=";
+    sha256 = "sha256-qYJBeo4nGr+Yl1D8yBW9sleM9EU5Fa7CUUG8bF8b/N4=";
   };
 
   meta = {
