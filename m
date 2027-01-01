From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] checkov: 3.4.14 -> 3.4.20
Date: Fri, 01 Jan 2027 23:22:56 +0000
Message-ID: <610352.patch.08cb23c9dc06@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/08cb23c9dc062243180f816737e07918d329a243
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/3.4.14...3.4.20

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.4.20
---
 pkgs/by-name/ch/checkov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index 8ab383804647..48f9d6aad055 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "checkov";
-  version = "3.4.14";
+  version = "3.4.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     tag = finalAttrs.version;
-    hash = "sha256-epOQaldx8l396GQkXPzuYY75aqxS8CrztS/hNMcMPEA=";
+    hash = "sha256-QySBV2R/q0HeYI1lPs9ArwyjFkl0QZvcJTEN0n5H2Zo=";
   };
 
   pythonRelaxDeps = [
