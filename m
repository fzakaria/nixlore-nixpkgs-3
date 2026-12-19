From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.azure-mgmt-web: 11.0.1 -> 11.1.0
Date: Sat, 19 Dec 2026 18:16:44 +0000
Message-ID: <604749.patch.647ddb1b3a4f@nixpkgs.nixlore.dev>
In-Reply-To: <604749@nixpkgs.nixlore.dev>
References: <604749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604749/commits/647ddb1b3a4fff9e123f08a41213b0266d8019f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219181644.qsHPNLRZFq8zmwupd1jendv7EayHBY2kMMArs-Pf7Ik@z>

---
 pkgs/development/python-modules/azure-mgmt-web/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-web/default.nix b/pkgs/development/python-modules/azure-mgmt-web/default.nix
index c91d71fb40a3..e36950a780f7 100644
--- a/pkgs/development/python-modules/azure-mgmt-web/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-web/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-web";
-  version = "11.0.1";
+  version = "11.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_web";
     inherit version;
-    hash = "sha256-HOjtf9aeHdTIIKKXZWQ+k5S1j0KLUBM2QT1RfAJ6FFk=";
+    hash = "sha256-3V53pNdPxHk1xCDDN+fpY4XJW8Hakrf1Zgh9+Nu+5bQ=";
   };
 
   build-system = [ setuptools ];
