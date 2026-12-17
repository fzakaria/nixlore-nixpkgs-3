From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msgraph-sdk: 1.67.0 -> 1.68.0
Date: Thu, 17 Dec 2026 09:17:26 +0000
Message-ID: <603602.patch.6fe80d38f746@nixpkgs.nixlore.dev>
In-Reply-To: <603602@nixpkgs.nixlore.dev>
References: <603602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603602/commits/6fe80d38f7466e05e6773667d6afac9cc55c7e0c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoftgraph/msgraph-sdk-python/compare/v1.67.0...v1.68.0

Changelog: https://github.com/microsoftgraph/msgraph-sdk-python/blob/v1.68.0/CHANGELOG.md
---
 pkgs/development/python-modules/msgraph-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msgraph-sdk/default.nix b/pkgs/development/python-modules/msgraph-sdk/default.nix
index c9b5e10064f8..96a16ce325bb 100644
--- a/pkgs/development/python-modules/msgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/msgraph-sdk/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msgraph-sdk";
-  version = "1.67.0";
+  version = "1.68.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoftgraph";
     repo = "msgraph-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/J93qyIdGcYssIxi986FusUzUFHW+9kHrCzGKWfSaAM=";
+    hash = "sha256-ZG6QLIiINPKp4R6Z84uX5ZDdiha6OtB3CmFnHBkzZ1I=";
   };
 
   build-system = [ flit-core ];
