From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/81] python3Packages.iamdata: 0.1.202612231 -> 0.1.202612261
Date: Sat, 26 Dec 2026 17:02:41 +0000
Message-ID: <607698.patch.385622582194@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/385622582194689b5fb74efc752cee2c4fa03895
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612231...v0.1.202612261

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612261
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 0dabe3809e43..8e1c80475225 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612231";
+  version = "0.1.202612261";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ki8NDN8WcY8eePf46q/M7ubQ1P4OfmMWqKS3pSZjcV0=";
+    hash = "sha256-cXDzwuTPX09fveOHe48wnva7mzSL0/K5vVrSQlLpctM=";
   };
 
   __darwinAllowLocalNetworking = true;
