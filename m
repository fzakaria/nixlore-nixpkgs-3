From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.iamdata: 0.1.202612301 -> 0.1.202612311
Date: Sat, 02 Jan 2027 14:10:53 +0000
Message-ID: <610635.patch.f4113b491abf@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/f4113b491abf6e7644169d4e97c7bcbd11c03890
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612301...v0.1.202612311

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612311
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index e8857efcfd63..827c27f74410 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612301";
+  version = "0.1.202612311";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TMLm7fKG5kQrzMR1E5ssC64+n1rxtjftRLiem3/N/kQ=";
+    hash = "sha256-4azRwSSbeljWMVhvr3+753AQXtVvPhr+0nC38D417QM=";
   };
 
   __darwinAllowLocalNetworking = true;
