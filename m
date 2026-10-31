From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] ski: 0.7.13 -> 0.7.14
Date: Sat, 31 Oct 2026 20:47:14 +0000
Message-ID: <581531.patch.8d8ba569a651@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/8d8ba569a651131f222f99b2ba9ca6f0bfce486c
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204714.3qh-TvomEaKIO9TKtjDK2A3mSdhe4OWn9rUfxTYr-7A@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 831897c07a50..48c1438e12f2 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.13";
+  version = "0.7.14";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MBImei6ZH4F3oUcxwc5OvMitoalGjD1rsJQa1Kp1w9k=";
+    hash = "sha256-iIq59XlOsk8kz/6Vuezlr3Ysm5q7bbArsmHHmpGqNdg=";
   };
 
-  cargoHash = "sha256-iKZGchUWqgy7WjoOdmnVXfV32cLST1gGTsYgcmj+z7E=";
+  cargoHash = "sha256-DUKGseou+UkwUOoFOOBJp0kj8Q/ivUWw5maNDni8PlE=";
 
   nativeBuildInputs = [
     pkg-config
