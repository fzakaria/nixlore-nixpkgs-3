From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-compute: 39.0.0 -> 39.1.0
Date: Wed, 27 Aug 2025 10:46:30 +0000
Message-ID: <437471.patch.0fefc4b2c724@nixpkgs.nixlore.dev>
In-Reply-To: <437471@nixpkgs.nixlore.dev>
References: <437471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437471/commits/0fefc4b2c7243534a2095bc41952ad578617f792
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/azure-mgmt-compute/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-compute/default.nix b/pkgs/development/python-modules/azure-mgmt-compute/default.nix
index 4a73702c2a6f..e890290beece 100644
--- a/pkgs/development/python-modules/azure-mgmt-compute/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-compute/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-compute";
-  version = "39.0.0";
+  version = "39.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_compute";
     inherit version;
-    hash = "sha256-AYfdAor8urh9Q1SYzRafnlT7tXwIeFvNWQCKmgEoYfo=";
+    hash = "sha256-O2ocmu0T7bruGlT5CbIrx3aHUZTKDQlrq0aNdKJ83Ic=";
   };
 
   build-system = [ setuptools ];
