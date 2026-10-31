From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] ski: 0.7.12 -> 0.7.13
Date: Sat, 31 Oct 2026 20:47:13 +0000
Message-ID: <581531.patch.55da17032a3a@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/55da17032a3a50dfb87939c89c9432c23267ff87
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204713.sJzwwWdC_Wzk5qyb57CLgYTVBzCd1ppbdUuqWAZyURA@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index a7481dd87c26..831897c07a50 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.12";
+  version = "0.7.13";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x25vlm4UKjg0NF5D/LY7uonyPY9/Agb+IuW7lo0quLg=";
+    hash = "sha256-MBImei6ZH4F3oUcxwc5OvMitoalGjD1rsJQa1Kp1w9k=";
   };
 
-  cargoHash = "sha256-j2py4b27fPzk1kaXpJO4vGjPfgZAz2cZUwlSSUhg7bM=";
+  cargoHash = "sha256-iKZGchUWqgy7WjoOdmnVXfV32cLST1gGTsYgcmj+z7E=";
 
   nativeBuildInputs = [
     pkg-config
