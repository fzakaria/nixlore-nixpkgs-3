From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612291 -> 0.1.202612301
Date: Wed, 30 Dec 2026 08:50:46 +0000
Message-ID: <609339.patch.6cdf281ed7df@nixpkgs.nixlore.dev>
In-Reply-To: <609339@nixpkgs.nixlore.dev>
References: <609339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609339/commits/6cdf281ed7df42466b8f1704d29219fea3386e6f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612291...v0.1.202612301

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612301
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index b78f6077cf1e..e8857efcfd63 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612291";
+  version = "0.1.202612301";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ppCUwYaGYXOu0nE401n1BpBMuXTEXAw7lbig6mreFl4=";
+    hash = "sha256-TMLm7fKG5kQrzMR1E5ssC64+n1rxtjftRLiem3/N/kQ=";
   };
 
   __darwinAllowLocalNetworking = true;
