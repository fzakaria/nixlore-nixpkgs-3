From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.12.12 -> 2026.12.13
Date: Mon, 14 Dec 2026 20:27:08 +0000
Message-ID: <602467.patch.60edcf1e0657@nixpkgs.nixlore.dev>
In-Reply-To: <602467@nixpkgs.nixlore.dev>
References: <602467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602467/commits/60edcf1e0657e387752b99075ffdf8f6860e387a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.12.12...2026.12.13

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.12.13
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 517cf45c1c5b..353a84e63100 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.12";
+  version = "2026.12.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-OWTGMhXdAxpDbterEYeSRMTqHT97p+iUUegkMgzeliM=";
+    hash = "sha256-zmtzCfmvJ01deyvSYuNPS9Nj39CmcHf+4+8wi4dVo4k=";
   };
 
   build-system = [ hatchling ];
