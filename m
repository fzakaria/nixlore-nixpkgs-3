From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612261 -> 0.1.202612271
Date: Sun, 27 Dec 2026 09:08:51 +0000
Message-ID: <607967.patch.4d515e070d5b@nixpkgs.nixlore.dev>
In-Reply-To: <607967@nixpkgs.nixlore.dev>
References: <607967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607967/commits/4d515e070d5b25cfef9d1da06c3b98db50a8cce5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612261...v0.1.202612271

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612271
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 8e1c80475225..79ff72a35de4 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612261";
+  version = "0.1.202612271";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cXDzwuTPX09fveOHe48wnva7mzSL0/K5vVrSQlLpctM=";
+    hash = "sha256-KHkDiioS8WWRIFWrjZSQDhr0mtRR8qsR6KVSqQnYrwQ=";
   };
 
   __darwinAllowLocalNetworking = true;
