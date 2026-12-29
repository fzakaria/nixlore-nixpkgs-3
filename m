From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: 0.67.1 -> 0.67.2
Date: Tue, 29 Dec 2026 18:39:36 +0000
Message-ID: <609055.patch.c7f4f0e2fd71@nixpkgs.nixlore.dev>
In-Reply-To: <609055@nixpkgs.nixlore.dev>
References: <609055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609055/commits/c7f4f0e2fd71976c88e82a2c41047a09cfc8bfdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 67be9e9ab0ed..f2bb0468ba33 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.67.1";
+  version = "0.67.2";
   __structuredAttrs = true;
 
   # Prefer repository rather than crate here
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-qM4lj+0qh6o80TKNxnPfwf3eFsfPVW0Lz01kza/ThKU=";
+    hash = "sha256-2P2lJFft/QFu1dLp596vgYphTVOumRDFObxr5lvugMM=";
   };
 
-  cargoHash = "sha256-UJSjER/1ySptDHXtSm8Ycu7z8qqF5wfn3xEKH4Npuxo=";
+  cargoHash = "sha256-s3JGLiT6qxII8hkRO4lWPqolqUazdfKbpMd6mGpJEeI=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
