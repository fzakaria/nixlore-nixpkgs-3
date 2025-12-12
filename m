From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-cosmos: 4.16.3 -> 4.17.2
Date: Fri, 12 Dec 2025 15:51:39 +0000
Message-ID: <470175.patch.444f70147415@nixpkgs.nixlore.dev>
In-Reply-To: <470175@nixpkgs.nixlore.dev>
References: <470175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470175/commits/444f70147415599c131c89b327a4d191071197c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-cosmos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-cosmos/default.nix b/pkgs/development/python-modules/azure-cosmos/default.nix
index 170922fd13d5..f815c54b505f 100644
--- a/pkgs/development/python-modules/azure-cosmos/default.nix
+++ b/pkgs/development/python-modules/azure-cosmos/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "azure-cosmos";
-  version = "4.16.3";
+  version = "4.17.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_cosmos";
     inherit version;
-    hash = "sha256-2gpNmVfeez8Biy67cot+BJRiPU21hjnrkszRQO3cEtM=";
+    hash = "sha256-N1TASZzTpZ7sEtj326yRmB7LHdfKSYLN5d+wBBQk2M0=";
   };
 
   build-system = [ setuptools ];
