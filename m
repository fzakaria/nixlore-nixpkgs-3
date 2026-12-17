From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: 0.65.0 -> 0.67.1
Date: Thu, 17 Dec 2026 10:16:07 +0000
Message-ID: <603621.patch.1c2dc275010f@nixpkgs.nixlore.dev>
In-Reply-To: <603621@nixpkgs.nixlore.dev>
References: <603621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603621/commits/1c2dc275010f95f335724fafbe87239931fa7b6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index db30041d73d6..67be9e9ab0ed 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.65.0";
+  version = "0.67.1";
   __structuredAttrs = true;
 
   # Prefer repository rather than crate here
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-TA2Nw7eXdQQLI7WhIPZ5vxN5n4zuZhVLrEczIzo2uPs=";
+    hash = "sha256-qM4lj+0qh6o80TKNxnPfwf3eFsfPVW0Lz01kza/ThKU=";
   };
 
-  cargoHash = "sha256-SbBRlOlmy641YK4YN13+XtPpjYlTysVBGphoPJv2Tzk=";
+  cargoHash = "sha256-UJSjER/1ySptDHXtSm8Ycu7z8qqF5wfn3xEKH4Npuxo=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
