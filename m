From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: 4.100.3 -> 4.100.4
Date: Tue, 29 Dec 2026 01:58:21 +0000
Message-ID: <608775.patch.60e778526c75@nixpkgs.nixlore.dev>
In-Reply-To: <608775@nixpkgs.nixlore.dev>
References: <608775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608775/commits/60e778526c757c1db70aa923d3cb1fb616bf9e88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exim/package.nix b/pkgs/by-name/ex/exim/package.nix
index 810695804aa0..7026519dd046 100644
--- a/pkgs/by-name/ex/exim/package.nix
+++ b/pkgs/by-name/ex/exim/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "exim";
-  version = "4.100.3";
+  version = "4.100.4";
 
   src = fetchurl {
     url = "https://ftp.exim.org/pub/exim/exim4/exim-${finalAttrs.version}.tar.xz";
-    hash = "sha256-frZutrZrv1IeS8PjDfbk2Nd3NEeFORbA4LTykK0qgIY=";
+    hash = "sha256-LK7ceDijB+1Gzz08zsrho5iLshKuE7odNUutjDv45Ks=";
   };
 
   enableParallelBuilding = true;
