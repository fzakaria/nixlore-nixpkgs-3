From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612181 -> 0.1.202612191
Date: Sat, 19 Dec 2026 07:24:41 +0000
Message-ID: <604556.patch.f5e3033f15ab@nixpkgs.nixlore.dev>
In-Reply-To: <604556@nixpkgs.nixlore.dev>
References: <604556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604556/commits/f5e3033f15ab32a9b390df3f4e088e516ec869d0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612181...v0.1.202612191

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612191
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index e90a7608c798..2987779fdc87 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612181";
+  version = "0.1.202612191";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-27ubvyI+j8e40A4Vul8tQMpiRseJksvFoVT/jItAZBM=";
+    hash = "sha256-ptngVmRz5T2pQpIMBEiZY3z02kNbPzR1WhSJZavF0qc=";
   };
 
   __darwinAllowLocalNetworking = true;
