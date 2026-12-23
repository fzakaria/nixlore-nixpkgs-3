From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612191 -> 0.1.202612231
Date: Wed, 23 Dec 2026 08:32:12 +0000
Message-ID: <606317.patch.9cb0346d9a30@nixpkgs.nixlore.dev>
In-Reply-To: <606317@nixpkgs.nixlore.dev>
References: <606317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606317/commits/9cb0346d9a30f5380c19e8db849f672e837b4509
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
