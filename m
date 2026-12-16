From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibacl: 0.7.3 -> 0.8.0
Date: Wed, 16 Dec 2026 05:51:36 +0000
Message-ID: <603066.patch.b4c380da7359@nixpkgs.nixlore.dev>
In-Reply-To: <603066@nixpkgs.nixlore.dev>
References: <603066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603066/commits/b4c380da7359035dfb12bd9ee1479437147fccc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibacl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibacl/default.nix b/pkgs/development/python-modules/pylibacl/default.nix
index ef94e00dacb6..fd272fd3d71d 100644
--- a/pkgs/development/python-modules/pylibacl/default.nix
+++ b/pkgs/development/python-modules/pylibacl/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "pylibacl";
-  version = "0.7.3";
+  version = "0.8.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nZ/7WA4MWC1d5ZgIf3X2lARYsjgQxhVSkUPGGxcr+SI=";
+    hash = "sha256-zawRMbGiO1+MBlJckXOWeugxEyObGjyGQE31KudMsC0=";
   };
 
   # ERROR: testExtended (tests.test_acls.AclExtensions)
