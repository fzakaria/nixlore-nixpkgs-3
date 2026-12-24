From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libopenmpt: 0.8.10 -> 0.8.11
Date: Thu, 24 Dec 2026 11:32:46 +0000
Message-ID: <606864.patch.7a0994139757@nixpkgs.nixlore.dev>
In-Reply-To: <606864@nixpkgs.nixlore.dev>
References: <606864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606864/commits/7a09941397574530b8fd007ff79587ab8a0b5692
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenmpt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libopenmpt/package.nix b/pkgs/by-name/li/libopenmpt/package.nix
index 4af1774969a1..e6656be63b22 100644
--- a/pkgs/by-name/li/libopenmpt/package.nix
+++ b/pkgs/by-name/li/libopenmpt/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libopenmpt";
-  version = "0.8.10";
+  version = "0.8.11";
 
   outputs = [
     "out"
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://lib.openmpt.org/files/libopenmpt/src/libopenmpt-${finalAttrs.version}+release.autotools.tar.gz";
-    hash = "sha256-l20lkojEDNKFdx930J7/PQJRRRHVZ37Pz7U75QEzF+I=";
+    hash = "sha256-jLnhlS+n3DYqMczpemxFht4i7fBC3kJxIajUkZ135yQ=";
   };
 
   enableParallelBuilding = true;
