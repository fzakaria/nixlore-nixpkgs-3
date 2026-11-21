From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] surfpool: 1.10.0 -> 1.12.0
Date: Sat, 21 Nov 2026 12:32:31 +0000
Message-ID: <591265.patch.7237de16a79a@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/7237de16a79a89fcc8f9fb90dade7ffc7610c962
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surfpool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
index 78b6e3ec8a0d..ce2d498d52a5 100644
--- a/pkgs/by-name/su/surfpool/package.nix
+++ b/pkgs/by-name/su/surfpool/package.nix
@@ -20,18 +20,18 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "surfpool-cli";
-  version = "1.10.0";
+  version = "1.12.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "solana-foundation";
     repo = "surfpool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xjA4iQl5jD6Y6vc5tz3ZcHAy0qeMxJ0DJtSGdkBwdAE=";
+    hash = "sha256-xiJD7NrnzDM0w3gIC6cBXFkaaKb2zMKUBPINY5JA1XM=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-EYZszK14oFiwfewk1xPWQnEvgS6p3v6YAL0t+HA4v/w=";
+  cargoHash = "sha256-Fx403O3+X1Td19obtJbYd4MW2Gm/3u8i1SOCfFXa9zM=";
 
   env = {
     RUSTFLAGS = "-Aunused";
