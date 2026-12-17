From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validate-pyproject-schema-store: 2026.12.13 -> 2026.12.15
Date: Thu, 17 Dec 2026 07:30:28 +0000
Message-ID: <603541.patch.ab1e8cbb35a7@nixpkgs.nixlore.dev>
In-Reply-To: <603541@nixpkgs.nixlore.dev>
References: <603541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603541/commits/ab1e8cbb35a77644776878fe6d5029497084a20e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.12.13...2026.12.15

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.12.15
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 353a84e63100..5806ecd7593c 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.13";
+  version = "2026.12.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-zmtzCfmvJ01deyvSYuNPS9Nj39CmcHf+4+8wi4dVo4k=";
+    hash = "sha256-5EE6JtoBejGtpxCSoaM2RAPJo6XnwQX5gwCQuaSKxvU=";
   };
 
   build-system = [ hatchling ];
