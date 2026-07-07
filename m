From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-network: 33.1.0 -> 34.0.0
Date: Tue, 07 Jul 2026 04:12:41 +0000
Message-ID: <539144.patch.00aa44cf924a@nixpkgs.nixlore.dev>
In-Reply-To: <539144@nixpkgs.nixlore.dev>
References: <539144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539144/commits/00aa44cf924ae2865494d3280a7f867fa748ec1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/azure-mgmt-network/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-network/default.nix b/pkgs/development/python-modules/azure-mgmt-network/default.nix
index 92ea18126473..3432f6cace74 100644
--- a/pkgs/development/python-modules/azure-mgmt-network/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-network/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-network";
-  version = "33.1.0";
+  version = "34.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_network";
     inherit (finalAttrs) version;
-    hash = "sha256-ykTpWWflML2sMv99fmR2yE6FIiXlquFI7vJpTzT5cQs=";
+    hash = "sha256-4uLyUt32jluFNyMogdoqEPzYire5GEVLmhlIsLeJPSw=";
   };
 
   build-system = [ setuptools ];
