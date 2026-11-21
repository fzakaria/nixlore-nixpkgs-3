From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] truehdd: 0.7.1 -> 0.8.0
Date: Sat, 21 Nov 2026 12:31:50 +0000
Message-ID: <591265.patch.3f138306aaeb@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/3f138306aaebc73e38107712add71c07e2f5efc5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/truehdd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/truehdd/package.nix b/pkgs/by-name/tr/truehdd/package.nix
index e186a61a5605..d208997fe6e0 100644
--- a/pkgs/by-name/tr/truehdd/package.nix
+++ b/pkgs/by-name/tr/truehdd/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "truehdd";
-  version = "0.7.1";
+  version = "0.8.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "truehdd";
     repo = "truehdd";
     tag = finalAttrs.version;
-    hash = "sha256-FTWZ2o6Cl1TPwh3t+c1r/pT/NGmMDRI3nS2DOWyIxfg=";
+    hash = "sha256-sfl4yN6xhWeU+x7DgpZbFjO0QtaRoYLFKJf98Ccxo+U=";
   };
 
-  cargoHash = "sha256-8DRzRwswv+U2VoPPd6nlCwAHZTh+gipi8hMFHAxSr4A=";
+  cargoHash = "sha256-exAG74h37JazIEwTzKrmhc/UhviWCQ7GYfOu4HL3on8=";
 
   env.VERGEN_GIT_DESCRIBE = finalAttrs.version;
 
