From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-resource-deploymentstacks: 1.0.0 -> 1.0.1
Date: Fri, 18 Dec 2026 10:21:59 +0000
Message-ID: <604138.patch.dcd75302d245@nixpkgs.nixlore.dev>
In-Reply-To: <604138@nixpkgs.nixlore.dev>
References: <604138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604138/commits/dcd75302d2456d63b52100f759e2febed8edc5e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-resource-deploymentstacks/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-resource-deploymentstacks/default.nix b/pkgs/development/python-modules/azure-mgmt-resource-deploymentstacks/default.nix
index 6b7c2065c2c9..011c1c058735 100644
--- a/pkgs/development/python-modules/azure-mgmt-resource-deploymentstacks/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-resource-deploymentstacks/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-resource-deploymentstacks";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_resource_deploymentstacks";
     inherit version;
-    hash = "sha256-gI3N1xc36cpOfLhLxip079VFe2ptsOVgfNNshv1YLcc=";
+    hash = "sha256-SqA1S6BmgTFmOnk1eGL5U0QkGe+rtIX8Kr6FwEkHCFQ=";
   };
 
   build-system = [ setuptools ];
