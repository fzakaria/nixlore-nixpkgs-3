From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] ski: 0.7.15 -> 0.7.16
Date: Sat, 31 Oct 2026 20:47:16 +0000
Message-ID: <581531.patch.16e307b20602@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/16e307b2060234cf8d363098e5d97bfe9064aac0
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204716.LPYViksNKlG0IPAuUDubKgFRsw4fDC8agKd0zy_C1BM@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 9be4d97ee802..88ec139f71cf 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.15";
+  version = "0.7.16";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jBOawo4UOwXexdVNsg+LkXEMdGGpMPpb8k5t+m8+1zA=";
+    hash = "sha256-gBSSs2W/Hfo6XsuJvbmrDS1G/w8yxOm4RxFeAd+BDuQ=";
   };
 
-  cargoHash = "sha256-9vs4LjVCLXOnCLNc9cszbI7VO8yT13YR/PPElhBiDK0=";
+  cargoHash = "sha256-oeXzYKjAYOERLbl38YpIx3cZZkSsdUPrH6l5my9m7Mk=";
 
   nativeBuildInputs = [
     pkg-config
