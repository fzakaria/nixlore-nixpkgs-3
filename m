From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612271 -> 0.1.202612281
Date: Mon, 28 Dec 2026 14:15:38 +0000
Message-ID: <608509.patch.6faa097a17f5@nixpkgs.nixlore.dev>
In-Reply-To: <608509@nixpkgs.nixlore.dev>
References: <608509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608509/commits/6faa097a17f5ae3b5a3fbb950c38ddf4a42de681
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612271...v0.1.202612281

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612281
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 79ff72a35de4..e3702ba91cd5 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612271";
+  version = "0.1.202612281";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KHkDiioS8WWRIFWrjZSQDhr0mtRR8qsR6KVSqQnYrwQ=";
+    hash = "sha256-Iu+Cl+jFrzTY8pHKU0/SOXC+eyfroXOa/1EgOw90FZU=";
   };
 
   __darwinAllowLocalNetworking = true;
