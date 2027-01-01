From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.iamdata: 0.1.202612311 -> 0.1.202701011
Date: Fri, 01 Jan 2027 23:56:25 +0000
Message-ID: <610364.patch.461a77785c27@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/461a77785c279164779bbcd2d37f14f963d7225c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612311...v0.1.202701011

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202701011
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 827c27f74410..191f851f3dae 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612311";
+  version = "0.1.202701011";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4azRwSSbeljWMVhvr3+753AQXtVvPhr+0nC38D417QM=";
+    hash = "sha256-pujc1j3ke4xVx1OmEJRvORxCdvUQnxBhf454T42H1M0=";
   };
 
   __darwinAllowLocalNetworking = true;
