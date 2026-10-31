From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] ski: 0.7.0 -> 0.7.1
Date: Sat, 31 Oct 2026 20:47:01 +0000
Message-ID: <581531.patch.eae718204922@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/eae7182049222480dc9c9c60ce49525b8dc4df28
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204701.Qos5C8jBtuiy3olrGz8xpINnuj3wt2sa2vd3Z1_dRK8@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index fb9b66a074e0..d83388d8edd2 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.0";
+  version = "0.7.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HrWpZKgiyL/8hNVYvSlNQkxxUgSwhzKMoRM4kpo/rPM=";
+    hash = "sha256-/4EvdYr3Eotk+4skVFNHXLQ5fGmMyeueh6t6lz2Dz/E=";
   };
 
-  cargoHash = "sha256-dWAosb2GiGj3oJEqVlGfXy1EfpMCBZa9uhlylvE2lqA=";
+  cargoHash = "sha256-xxOu18/fwuqFp2GMHhet96gQy0COQphRdKHXaySTMfQ=";
 
   nativeBuildInputs = [
     pkg-config
