From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.iamdata: 0.1.202612171 -> 0.1.202612181
Date: Sat, 19 Dec 2026 09:39:15 +0000
Message-ID: <604580.patch.44ba866c813b@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/44ba866c813b730bcb9fea0c3d7722d155d7e756
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612171...v0.1.202612181

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612181
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 98bac3f4605c..e90a7608c798 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612171";
+  version = "0.1.202612181";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k5qcfpfCpQNmhxLef4k48+NrllraVlvsw6xBnOuLBDs=";
+    hash = "sha256-27ubvyI+j8e40A4Vul8tQMpiRseJksvFoVT/jItAZBM=";
   };
 
   __darwinAllowLocalNetworking = true;
