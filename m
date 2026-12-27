From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysigma-backend-opensearch: 2.1.0 -> 2.2.0
Date: Sun, 27 Dec 2026 10:51:30 +0000
Message-ID: <607993.patch.5f8dd3724e56@nixpkgs.nixlore.dev>
In-Reply-To: <607993@nixpkgs.nixlore.dev>
References: <607993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607993/commits/5f8dd3724e56c5757e5cb323e8ef328cc3fc1936
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-opensearch/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix b/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
index d35443ea3b11..fff3958b3106 100644
--- a/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-opensearch";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-opensearch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9lpvP4lWMx0eU/ZdmTV8V34wJRbvmRvTeBAJMk2TRuw=";
+    hash = "sha256-DV3/lMUdyNI80nwPcluWMOBcCbt41LE/tGPoGu8qkQM=";
   };
 
   pythonRelaxDeps = [ "pysigma" ];
