From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] ski: 0.7.4 -> 0.7.5
Date: Sat, 31 Oct 2026 20:47:05 +0000
Message-ID: <581531.patch.0735b7514b91@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/0735b7514b9159abadb792e2018061b91bc9cdec
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204705.AOjDCTgDop3L3-U9UAAVkVcOGzH6a9Rj73xanNMgPLg@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index b1935aa99417..3701eaf149d2 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.4";
+  version = "0.7.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m5BcyPq9GYZloKA3oNup3qzkqtq6yKwP05SY4UKsexY=";
+    hash = "sha256-6WcvUt/gztjisXJyiBgta3PsoqOEvJA3UtPK3JkATLY=";
   };
 
-  cargoHash = "sha256-iJVJzo2VdxdkqOWBtLMutsRsbZKr4cXX5FQJ2i7+tiA=";
+  cargoHash = "sha256-hA7LBYDLRjjL9TvId/urhS6O677byzzrPej3Vsm25Dg=";
 
   nativeBuildInputs = [
     pkg-config
