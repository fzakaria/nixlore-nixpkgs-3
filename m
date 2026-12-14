From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rsl-rl-lib: 6.0.0 -> 6.1.0
Date: Mon, 14 Dec 2026 10:44:49 +0000
Message-ID: <602272.patch.e4f349c2d328@nixpkgs.nixlore.dev>
In-Reply-To: <602272@nixpkgs.nixlore.dev>
References: <602272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602272/commits/e4f349c2d328ccbf4c60dcab035f4e4200a45b47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rsl-rl-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rsl-rl-lib/default.nix b/pkgs/development/python-modules/rsl-rl-lib/default.nix
index d48deeaa3331..51f2b95d8fb1 100644
--- a/pkgs/development/python-modules/rsl-rl-lib/default.nix
+++ b/pkgs/development/python-modules/rsl-rl-lib/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rsl-rl-lib";
-  version = "6.0.0";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "leggedrobotics";
     repo = "rsl_rl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XTrRus4D6BxQU1KriKQscvRu//JepBH0Q8WqslGYzT8=";
+    hash = "sha256-R/XcSvzjr2SrL2nzNXmB6LBxXTHz2IheOcqWl1FNeMs=";
   };
 
   build-system = [
