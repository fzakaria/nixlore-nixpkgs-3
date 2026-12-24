From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluesky-pds: 0.4.5069 -> 0.4.7001
Date: Thu, 24 Dec 2026 12:00:22 +0000
Message-ID: <606882.patch.b851caf25f15@nixpkgs.nixlore.dev>
In-Reply-To: <606882@nixpkgs.nixlore.dev>
References: <606882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606882/commits/b851caf25f15f4b4c3fa4ddad030e5be5d03a06b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluesky-pds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index bded748bc205..d7a795cea50d 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -27,13 +27,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pds";
-  version = "0.4.5069";
+  version = "0.4.7001";
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
     repo = "pds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pAs9/wZMk/VxRUsSGpA6sgaHXW3UiW3/l06NdegejTs=";
+    hash = "sha256-IXEEMm6+sLHR7n9HvE9x4XUFmofhrVrgMy/zeJapiHs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/service";
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-uN38EsmbVnGLqTM18UFXqlaYyrZTq5PPCljSSse1W7E=";
+    hash = "sha256-+pBYTIKZVxw3mi9PXME6UkJR1ctI5m33rFclfatK1+s=";
   };
 
   buildPhase = ''
