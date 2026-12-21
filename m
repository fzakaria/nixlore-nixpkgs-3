From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyforeca: 0.4.1 -> 0.5.0
Date: Mon, 21 Dec 2026 01:34:02 +0000
Message-ID: <605304.patch.989c79a100dd@nixpkgs.nixlore.dev>
In-Reply-To: <605304@nixpkgs.nixlore.dev>
References: <605304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605304/commits/989c79a100dd6d3db33326e81043020a337ddf2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221013402.geiz-tToGW-JRBAYhuLlXyyV3faguAf0tm0IpZfG2T0@z>

---
 pkgs/development/python-modules/pyforeca/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyforeca/default.nix b/pkgs/development/python-modules/pyforeca/default.nix
index 21c512ec8449..02e92baafae7 100644
--- a/pkgs/development/python-modules/pyforeca/default.nix
+++ b/pkgs/development/python-modules/pyforeca/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyforeca";
-  version = "0.4.1";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "foreca-dev";
     repo = "pyforeca";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-njOxGhr5EvwQyjjejjs9CTmDmKtRmwkqm853i7KkbQM=";
+    hash = "sha256-sGCyzQOr+1dFoyEDSLdmRnRZJj42UsTqfOKBq9ro2bo=";
   };
 
   build-system = [ hatchling ];
