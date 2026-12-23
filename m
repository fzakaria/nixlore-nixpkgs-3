From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hightime: 1.0.0 -> 1.1.0.dev0
Date: Wed, 23 Dec 2026 16:04:26 +0000
Message-ID: <606531.patch.c028e5043294@nixpkgs.nixlore.dev>
In-Reply-To: <606531@nixpkgs.nixlore.dev>
References: <606531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606531/commits/c028e5043294a6c86770f5ba16adbe83c4a67064
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hightime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hightime/default.nix b/pkgs/development/python-modules/hightime/default.nix
index 560d7708e84f..cd797740fad1 100644
--- a/pkgs/development/python-modules/hightime/default.nix
+++ b/pkgs/development/python-modules/hightime/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hightime";
-  version = "1.0.0";
+  version = "1.1.0.dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ni";
     repo = "hightime";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5WEr2tOxQap+otV8DCdIi3MkfHol4TU4qZXf4u2EQhY=";
+    hash = "sha256-2qW/UY86OrIDEMHz+brjMwNH2imblAn6lPSetf0t9qI=";
   };
 
   build-system = [
