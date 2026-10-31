From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] ski: 0.6.1 -> 0.6.2
Date: Sat, 31 Oct 2026 20:46:57 +0000
Message-ID: <581531.patch.73574d6db7e2@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/73574d6db7e247b36204d5e06dfbb9bceb251080
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204657.AtoQEzRAvxNbDSeEx7RSdct2XSS8sE1NPeA7aFumhJU@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index d3e5cc4e51e4..0405b6dfaccc 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.6.1";
+  version = "0.6.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-luQw+Y0pmqP59r7aAsVhSbe2BIh2CqCZGvJZx8xnbCQ=";
+    hash = "sha256-/qH7Lk4+crzUW7UrspIao6vCU69ecFOPW2lPJWvdJuI=";
   };
 
-  cargoHash = "sha256-8vMsL0WGuRe4Wu8DEqyYj3iPxPqtoS9RhJg8l5PMa3U=";
+  cargoHash = "sha256-r9JYMW1cW2sbsXK4Q5G6xb+hozf/s90pB8tuWZ00Q0w=";
 
   nativeBuildInputs = [
     pkg-config
