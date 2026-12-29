From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612281 -> 0.1.202612291
Date: Tue, 29 Dec 2026 09:39:31 +0000
Message-ID: <608856.patch.968f17c34a14@nixpkgs.nixlore.dev>
In-Reply-To: <608856@nixpkgs.nixlore.dev>
References: <608856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608856/commits/968f17c34a14b1029962e8b390f004f88f1c223a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612281...v0.1.202612291

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612291
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index e3702ba91cd5..b78f6077cf1e 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612281";
+  version = "0.1.202612291";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Iu+Cl+jFrzTY8pHKU0/SOXC+eyfroXOa/1EgOw90FZU=";
+    hash = "sha256-ppCUwYaGYXOu0nE401n1BpBMuXTEXAw7lbig6mreFl4=";
   };
 
   __darwinAllowLocalNetworking = true;
