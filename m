From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsynapsed: 0.6.0 -> 0.7.1
Date: Wed, 30 Dec 2026 19:31:33 +0000
Message-ID: <609543.patch.25857eea7293@nixpkgs.nixlore.dev>
In-Reply-To: <609543@nixpkgs.nixlore.dev>
References: <609543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609543/commits/25857eea7293da1fa365a0a6a0f64d51011cfd56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsynapsed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unsynapsed/package.nix b/pkgs/by-name/un/unsynapsed/package.nix
index 875a6f741c7c..c1f8fe45cacd 100644
--- a/pkgs/by-name/un/unsynapsed/package.nix
+++ b/pkgs/by-name/un/unsynapsed/package.nix
@@ -38,7 +38,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "unsynapsed";
-  version = "0.6.0";
+  version = "0.7.1";
 
   __structuredAttrs = true;
 
@@ -46,10 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "remesis";
     repo = "UnSynapsed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DzYEbrujDv0W4H5/pRMA2TO5mQvXE7hGi8J1wbY6RaA=";
+    hash = "sha256-u/Oc2Hy1IzhqZbzWu9yJSZUUAEv/gpNKP9ejTAw1Dxo=";
   };
 
-  cargoHash = "sha256-IUqdlc8U7kDrCZ9TEjgtOjDOOX+cTAQdIM63wN7Oo9k=";
+  cargoHash = "sha256-SCFbUU8TQCidVTN/Y4aefiu4dUsQf+/RodNCu5FeEm0=";
 
   nativeBuildInputs = [
     pkg-config
