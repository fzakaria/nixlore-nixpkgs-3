From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armadillo: 15.4.1 -> 15.8.1
Date: Sun, 02 Aug 2026 09:13:31 +0000
Message-ID: <548365.patch.4635ef665122@nixpkgs.nixlore.dev>
In-Reply-To: <548365@nixpkgs.nixlore.dev>
References: <548365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548365/commits/4635ef66512206d94170de61176356b85734975a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armadillo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/armadillo/package.nix b/pkgs/by-name/ar/armadillo/package.nix
index 7c1206d274d3..9641af73cacd 100644
--- a/pkgs/by-name/ar/armadillo/package.nix
+++ b/pkgs/by-name/ar/armadillo/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "armadillo";
-  version = "15.4.1";
+  version = "15.8.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/arma/armadillo-${finalAttrs.version}.tar.xz";
-    hash = "sha256-EngbrzPHG2IsLwQP0nFDR50SDsidQPiJYh8LG7YjLic=";
+    hash = "sha256-FvMkjLnGR57png5+jlChsvlZexoKcZCGGnVSuFFiY6I=";
   };
 
   nativeBuildInputs = [ cmake ];
