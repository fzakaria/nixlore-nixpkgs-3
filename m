From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textile: 4.0.5 -> 4.0.7
Date: Wed, 23 Dec 2026 15:50:01 +0000
Message-ID: <606526.patch.aaed9b493fa4@nixpkgs.nixlore.dev>
In-Reply-To: <606526@nixpkgs.nixlore.dev>
References: <606526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606526/commits/aaed9b493fa40abf8d337035b09d9456bf82ba0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textile/default.nix b/pkgs/development/python-modules/textile/default.nix
index 0f26ff3870bb..0cf646a6efaa 100644
--- a/pkgs/development/python-modules/textile/default.nix
+++ b/pkgs/development/python-modules/textile/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "textile";
-  version = "4.0.5";
+  version = "4.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "textile";
     repo = "python-textile";
     tag = finalAttrs.version;
-    hash = "sha256-wbR/IGbJkoGk1E6ymEhmqR3GUMymLPExnclYOP39yts=";
+    hash = "sha256-aCHySLtrX7pmoCqs4dH+51JhCb1647+AkGaRNu65/Gc=";
   };
 
   build-system = [
