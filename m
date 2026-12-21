From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plumed: 2.10.2 -> 2.11b
Date: Mon, 21 Dec 2026 11:40:18 +0000
Message-ID: <605462.patch.700d1e92b3eb@nixpkgs.nixlore.dev>
In-Reply-To: <605462@nixpkgs.nixlore.dev>
References: <605462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605462/commits/700d1e92b3eb6985cb49d00c6a3702acbc112d0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plumed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plumed/package.nix b/pkgs/by-name/pl/plumed/package.nix
index 1f8026425e87..233732b01a90 100644
--- a/pkgs/by-name/pl/plumed/package.nix
+++ b/pkgs/by-name/pl/plumed/package.nix
@@ -13,7 +13,7 @@ assert !blas.isILP64;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "plumed";
-  version = "2.10.2";
+  version = "2.11b";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "plumed";
     repo = "plumed2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IHmELGzF4LjpNNPuojT+QJ2rKt2d5zPhGixFDYbwTg0=";
+    hash = "sha256-bd+y01Xr/FtUTGZjxDUZ3eKLAqAMlBiExOCQ40SuGzc=";
   };
 
   postPatch = ''
