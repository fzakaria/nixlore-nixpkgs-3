From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastgit: 0.1.6 -> 0.1.9
Date: Tue, 29 Dec 2026 21:41:58 +0000
Message-ID: <609139.patch.e812ca53934f@nixpkgs.nixlore.dev>
In-Reply-To: <609139@nixpkgs.nixlore.dev>
References: <609139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609139/commits/e812ca53934f7b39bb96c793d3e799fe7bd498b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastgit/compare/0.1.6...0.1.9

Changelog: https://github.com/AnswerDotAI/fastgit/blob/0.1.9/CHANGELOG.md
---
 pkgs/development/python-modules/fastgit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastgit/default.nix b/pkgs/development/python-modules/fastgit/default.nix
index f8566825cf7e..36d8f40a8f25 100644
--- a/pkgs/development/python-modules/fastgit/default.nix
+++ b/pkgs/development/python-modules/fastgit/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastgit";
-  version = "0.1.6";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastgit";
     tag = finalAttrs.version;
-    hash = "sha256-OwCCZ553YF7ENg7OM5okCstvkgff0eUnwzA8WtkPiao=";
+    hash = "sha256-sMJl1qWYODhDFc01VO7DyBJ9awTZ8s/Rw2caf0tEYPE=";
   };
 
   build-system = [ setuptools ];
