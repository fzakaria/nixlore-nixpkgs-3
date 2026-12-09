From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-11-25 -> 2026.1.0-unstable-2026-12-19
Date: Wed, 09 Dec 2026 17:57:17 +0000
Message-ID: <599950.patch.6f35e68297fe@nixpkgs.nixlore.dev>
In-Reply-To: <599950@nixpkgs.nixlore.dev>
References: <599950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599950/commits/6f35e68297feaef96d3795d8b66c47402df0928c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index ca533bf88746..c3cfecb599df 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-11-25";
+  version = "2026.1.0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "5159fc34be5dabf2a7be5a7c07f3904cdfde27e7";
-    hash = "sha256-mQmd04yp0lIuy+L4xV9ctg4Ys/5S1hAcPkFq4/3jY74=";
+    rev = "232a44dc113f811f8cb73190a9b757ccb53d2321";
+    hash = "sha256-gieZzfn3LWw0qzvCwvbAnbKGCTN2arzhwXm9/3GlYtg=";
     fetchSubmodules = true;
   };
 
