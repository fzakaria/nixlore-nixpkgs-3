From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-containerservice: 41.9.0 -> 41.10.0
Date: Wed, 23 Dec 2026 23:57:58 +0000
Message-ID: <606709.patch.83ce9ca443d8@nixpkgs.nixlore.dev>
In-Reply-To: <606709@nixpkgs.nixlore.dev>
References: <606709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606709/commits/83ce9ca443d8d55f745f8ae6c9adb602379fbe0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-containerservice/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix b/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
index 5ec652ca636b..5ad59c474999 100644
--- a/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-containerservice";
-  version = "41.9.0";
+  version = "41.10.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_containerservice";
     inherit version;
-    hash = "sha256-0l5DK4xAsTjt03ROGCQZsL3+rM/pR2xKunNz8aIvgpI=";
+    hash = "sha256-pBE/EGRdevQ2sXtPDWTsevESPTYn4kLOsrCEeVRrybM=";
   };
 
   build-system = [ setuptools ];
