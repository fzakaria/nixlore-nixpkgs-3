From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202701011 -> 0.1.202701021
Date: Sat, 02 Jan 2027 16:37:45 +0000
Message-ID: <610675.patch.015f86d23ead@nixpkgs.nixlore.dev>
In-Reply-To: <610675@nixpkgs.nixlore.dev>
References: <610675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610675/commits/015f86d23eada08909887e55580462ef50bb669c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202701011...v0.1.202701021

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202701021
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 191f851f3dae..4c3ce3660b37 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202701011";
+  version = "0.1.202701021";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pujc1j3ke4xVx1OmEJRvORxCdvUQnxBhf454T42H1M0=";
+    hash = "sha256-qMHX3RsQvL0EHBMQQqYBAaVum8BY0w77CS+HN3TSLuI=";
   };
 
   __darwinAllowLocalNetworking = true;
