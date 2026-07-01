From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-frontdoor: 1.2.0 -> 2.1.0
Date: Wed, 01 Jul 2026 07:09:39 +0000
Message-ID: <537302.patch.0083b0c0e67a@nixpkgs.nixlore.dev>
In-Reply-To: <537302@nixpkgs.nixlore.dev>
References: <537302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537302/commits/0083b0c0e67a7c7934648894fd719670c3c3011e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-frontdoor/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-frontdoor/default.nix b/pkgs/development/python-modules/azure-mgmt-frontdoor/default.nix
index e90cb6967f8e..274236867208 100644
--- a/pkgs/development/python-modules/azure-mgmt-frontdoor/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-frontdoor/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-frontdoor";
-  version = "1.2.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_frontdoor";
     inherit version;
-    hash = "sha256-DSV/vIE6r0wgPLpHfT4ODqNoxzeCPIlAksmsnEuExSg=";
+    hash = "sha256-wnuMhlKefJXNdlPTk0YJRuodlHga3cM7JBIJ1lhiH2c=";
   };
 
   build-system = [ setuptools ];
