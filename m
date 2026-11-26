From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] klipper: 0.13.0-unstable-2026-10-01 -> 0.14.0-unstable-2026-11-24
Date: Thu, 26 Nov 2026 14:41:13 +0000
Message-ID: <593662.patch.67dff3310702@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/67dff3310702dea4e3175bc1990b1650c44ff504
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144113.KzVnoUEdqnbsbU5569VMYKdnfjs-80Od_tmFlvvVFAU@z>

---
 pkgs/by-name/kl/klipper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kl/klipper/package.nix b/pkgs/by-name/kl/klipper/package.nix
index 8c24268738cd..7f19c212bd5e 100644
--- a/pkgs/by-name/kl/klipper/package.nix
+++ b/pkgs/by-name/kl/klipper/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.13.0-unstable-2026-10-01";
+  version = "0.14.0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "Klipper3d";
     repo = "klipper";
-    rev = "e2b99a9159f992169c1ba53029dec020e850cc99";
-    sha256 = "sha256-kB7RYtPkukZ2ZKBCRZBRf6bM6muP0u+qN2Q29qNno5k=";
+    rev = "7558e8c2f6f3f2ca4b5ff1ddd85d2b82f0c3881d";
+    sha256 = "sha256-zWy8lV7pwLd86F3/GRuP0zWVHkHTQvVfNBIMZegMHyI=";
   };
 
   sourceRoot = "${src.name}/klippy";
