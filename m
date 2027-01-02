From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtracer: 1.0.0 -> 1.1.0
Date: Sat, 02 Jan 2027 10:49:58 +0000
Message-ID: <610508.patch.38bd61f830ce@nixpkgs.nixlore.dev>
In-Reply-To: <610508@nixpkgs.nixlore.dev>
References: <610508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610508/commits/38bd61f830ce20f066a8c63f84df2e7720696d17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtracer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vt/vtracer/package.nix b/pkgs/by-name/vt/vtracer/package.nix
index 535ccf6270a8..94b1e2a31bbe 100644
--- a/pkgs/by-name/vt/vtracer/package.nix
+++ b/pkgs/by-name/vt/vtracer/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vtracer";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "visioncortex";
     repo = "vtracer";
     tag = finalAttrs.version;
-    hash = "sha256-qvckgy6lk6X9CrTQDQDrZjhlcW6rvvxMdejCgg7K88s=";
+    hash = "sha256-qrxhDaBg+6VV2tw6aj5b0i7Kd0PM1MC/b4leqUKpJuw=";
   };
 
-  cargoHash = "sha256-JAe3F3gqwMvywczJVeeUYR1M54acbml0z+l+2g0gX/o=";
+  cargoHash = "sha256-OpxUQ2Clbyws5tGC0TX+rDxVfUd4xna7yVw2BuqDmxc=";
 
   meta = {
     description = "Raster to Vector Graphics Converter";
