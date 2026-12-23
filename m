From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612191 -> 0.1.202612231
Date: Wed, 23 Dec 2026 20:18:09 +0000
Message-ID: <606612.patch.6fc13123d173@nixpkgs.nixlore.dev>
In-Reply-To: <606612@nixpkgs.nixlore.dev>
References: <606612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606612/commits/6fc13123d173f4fc4fc1e04deb3e211620b3fbb4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612191...v0.1.202612231

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612231
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 2987779fdc87..0dabe3809e43 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612191";
+  version = "0.1.202612231";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ptngVmRz5T2pQpIMBEiZY3z02kNbPzR1WhSJZavF0qc=";
+    hash = "sha256-ki8NDN8WcY8eePf46q/M7ubQ1P4OfmMWqKS3pSZjcV0=";
   };
 
   __darwinAllowLocalNetworking = true;
