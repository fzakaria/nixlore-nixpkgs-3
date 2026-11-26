From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] valhalla: 3.9.1 -> 3.9.3
Date: Thu, 26 Nov 2026 14:40:55 +0000
Message-ID: <593662.patch.3e892f56bb14@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/3e892f56bb14b71f88ae26a21071c5fef4da3132
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144055.lsqvsgLfGcaVINzwXgO_J2atnnCB36E_ltPHV5X8Iq4@z>

---
 pkgs/by-name/va/valhalla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valhalla/package.nix b/pkgs/by-name/va/valhalla/package.nix
index 559dc1e6725f..9abc121cd576 100644
--- a/pkgs/by-name/va/valhalla/package.nix
+++ b/pkgs/by-name/va/valhalla/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valhalla";
-  version = "3.9.1";
+  version = "3.9.3";
 
   src = fetchFromGitHub {
     owner = "valhalla";
     repo = "valhalla";
     tag = finalAttrs.version;
-    hash = "sha256-qgp4lkZ414fe5/X88e8po3ynygcoUN3UM+R1hbz00WY=";
+    hash = "sha256-lrt1dDAOUkHstmc+PlF2zhy+AEAtmr57Vvj+9w1mXU8=";
     fetchSubmodules = true;
   };
 
