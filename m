From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.types-jsonschema: 4.26.0.20261006 -> 4.26.0.20261224
Date: Mon, 28 Dec 2026 00:55:24 +0000
Message-ID: <608285.patch.12350942137b@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/12350942137b6d2d809b1e0e693c1308f137843b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-jsonschema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-jsonschema/default.nix b/pkgs/development/python-modules/types-jsonschema/default.nix
index 886b07c3accb..227f807bfe47 100644
--- a/pkgs/development/python-modules/types-jsonschema/default.nix
+++ b/pkgs/development/python-modules/types-jsonschema/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-jsonschema";
-  version = "4.26.0.20261006";
+  version = "4.26.0.20261224";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_jsonschema";
     inherit (finalAttrs) version;
-    hash = "sha256-PrfbYbaBnUCt39qscXPnSQcafUqaQ5TwyERZjshLJQA=";
+    hash = "sha256-MhdA4xgDW5Mh3S7v+I5DFMHIzO3MfzOfYBI5Tu/lRi8=";
   };
 
   build-system = [ setuptools ];
