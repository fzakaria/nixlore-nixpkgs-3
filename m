From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] ski: 0.7.5 -> 0.7.6
Date: Sat, 31 Oct 2026 20:47:06 +0000
Message-ID: <581531.patch.746fb14cba3a@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/746fb14cba3aac275e5f655ae3ff3fc5033020ab
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204706.1D76yitTLQJPeUatx2c4xkymxDakLSRGWEbPGeD45WU@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 3701eaf149d2..b1478416fa7e 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.5";
+  version = "0.7.6";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6WcvUt/gztjisXJyiBgta3PsoqOEvJA3UtPK3JkATLY=";
+    hash = "sha256-YH1XjtPQ1qMOMuTM+AR8ES/zJkUfXmPKDyH6BEuGiPg=";
   };
 
-  cargoHash = "sha256-hA7LBYDLRjjL9TvId/urhS6O677byzzrPej3Vsm25Dg=";
+  cargoHash = "sha256-y02pz9fEU2yqJKjvVRq83xKaBRVvtW+FQz4S7a3peLY=";
 
   nativeBuildInputs = [
     pkg-config
