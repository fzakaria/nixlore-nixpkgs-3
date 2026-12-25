From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-artwork: 1.9.9 -> 2.0.1
Date: Fri, 25 Dec 2026 02:24:40 +0000
Message-ID: <607109.patch.ce41e7e65cc0@nixpkgs.nixlore.dev>
In-Reply-To: <607109@nixpkgs.nixlore.dev>
References: <607109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607109/commits/ce41e7e65cc0aaec6662e3148c203ef8738c9dd3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-artwork/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-artwork/package.nix b/pkgs/by-name/mi/mint-artwork/package.nix
index 7cbb3aadd01e..8e2f2940d970 100644
--- a/pkgs/by-name/mi/mint-artwork/package.nix
+++ b/pkgs/by-name/mi/mint-artwork/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mint-artwork";
-  version = "1.9.9";
+  version = "2.0.1";
 
   src = fetchurl {
     urls = [
       "http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${finalAttrs.version}.tar.xz"
       "https://web.archive.org/web/20261202130025/http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${finalAttrs.version}.tar.xz"
     ];
-    hash = "sha256-0rTeboRmW+2SgvK+3i+3D68Nm056JeVDXB2JrjOK1Xo=";
+    hash = "sha256-ABtOz9+P9mgMqfvLijxt2F+evaRvMSBkgwMjHX3wXAQ=";
   };
 
   nativeBuildInputs = [
