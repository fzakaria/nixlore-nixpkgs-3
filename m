From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faketty: 1.0.21 -> 1.0.22
Date: Wed, 16 Dec 2026 05:02:32 +0000
Message-ID: <603059.patch.2a2c0361c5d9@nixpkgs.nixlore.dev>
In-Reply-To: <603059@nixpkgs.nixlore.dev>
References: <603059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603059/commits/2a2c0361c5d9172485962be6b52da55585225d35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faketty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/faketty/package.nix b/pkgs/by-name/fa/faketty/package.nix
index acef5883cdfe..808c47181a79 100644
--- a/pkgs/by-name/fa/faketty/package.nix
+++ b/pkgs/by-name/fa/faketty/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "faketty";
-  version = "1.0.21";
+  version = "1.0.22";
 
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-IDikuswaa8QZovwoks31hrmsFDtcniiaIddSXrU5pjI=";
+    hash = "sha256-TXweBRvdMaZBC+e1J1vi6//jYDKWI1sC7z3wa7qsXyQ=";
   };
 
-  cargoHash = "sha256-D72i5v/sVCC9bBOMmi62IFy9jPMSnmNcYLTyOaANVM0=";
+  cargoHash = "sha256-d/T7ss9Heyb7TK9GmJvFWrmnmyFQYCG9JkrldC9LX9I=";
 
   postPatch = ''
     patchShebangs tests/test.sh
