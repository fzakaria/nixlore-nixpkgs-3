From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysigma-backend-sqlite: 2.3.0 -> 2.4.0
Date: Fri, 01 Jan 2027 01:30:23 +0000
Message-ID: <610016.patch.8a56fd992ce8@nixpkgs.nixlore.dev>
In-Reply-To: <610016@nixpkgs.nixlore.dev>
References: <610016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610016/commits/8a56fd992ce89da6489d51a56c51aa34c1f23e90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-sqlite/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
index 93e7779bc15b..66ddcac03d4c 100644
--- a/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-sqlite/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-sqlite";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-sqlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xTQwyrqGyDE3e6M3sBvrbn1Q6tNhq2cZ/iHoQ0pbWmE=";
+    hash = "sha256-Gr/VcxY6hm8cNinaBh9NfwWKvyPOraZvv4UYO4eIB5g=";
   };
 
   pythonRelaxDeps = [ "pysigma" ];
