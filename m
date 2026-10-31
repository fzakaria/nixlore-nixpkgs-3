From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] ski: 0.7.6 -> 0.7.7
Date: Sat, 31 Oct 2026 20:47:07 +0000
Message-ID: <581531.patch.1e22c45c28fc@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/1e22c45c28fc05c62dcb0bc03f5d58b39f54d08d
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204707.Y9nX3fJvV4nuA8uZO1RGR4SwRSQ6ZRsLBv3Ljxp8PI8@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index b1478416fa7e..c304d5c00aa8 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.6";
+  version = "0.7.7";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YH1XjtPQ1qMOMuTM+AR8ES/zJkUfXmPKDyH6BEuGiPg=";
+    hash = "sha256-FEs6RbYTu2Ma0eg8Txzf1KiX7vfqu9+t764VMn+lutc=";
   };
 
-  cargoHash = "sha256-y02pz9fEU2yqJKjvVRq83xKaBRVvtW+FQz4S7a3peLY=";
+  cargoHash = "sha256-hOodOZnTnxkap6Dt6cmw02DswvmF8DN55u56SpbBDaI=";
 
   nativeBuildInputs = [
     pkg-config
