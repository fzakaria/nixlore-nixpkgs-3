From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diego: 0.24.0 -> 0.25.0
Date: Wed, 16 Dec 2026 07:49:11 +0000
Message-ID: <603097.patch.009082b0d98c@nixpkgs.nixlore.dev>
In-Reply-To: <603097@nixpkgs.nixlore.dev>
References: <603097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603097/commits/009082b0d98c9db48b11c946c7212dcd02626746
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diego/package.nix b/pkgs/by-name/di/diego/package.nix
index b95fd6f1a5c0..dc9a10081fe9 100644
--- a/pkgs/by-name/di/diego/package.nix
+++ b/pkgs/by-name/di/diego/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diego";
-  version = "0.24.0";
+  version = "0.25.0";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kent-tokyo";
     repo = "diego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RnQezfJ+4d81Sl+b8PvEeRGRddniIHJZ1u/oqdA4okc=";
+    hash = "sha256-nY1HOygfr/ZKwI6TN08q9G7AkZTuBShnRWg4HlWa7d4=";
   };
 
-  cargoHash = "sha256-ODikAKNgZFthhMdPH5Os/SKFY3BGUhYjvVjSm/tx4/A=";
+  cargoHash = "sha256-CmLFW/13HBGFQYGREqeYiGBTYWlrL9Yfug8Im/cz2R4=";
 
   nativeBuildInputs = [ pkg-config ];
 
