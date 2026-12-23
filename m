From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.3.32 -> 2.3.33
Date: Wed, 23 Dec 2026 20:17:35 +0000
Message-ID: <606610.patch.b1ff0a1d872d@nixpkgs.nixlore.dev>
In-Reply-To: <606610@nixpkgs.nixlore.dev>
References: <606610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606610/commits/b1ff0a1d872d47e537fd93dafefe7665348328b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.3.32...2.3.33

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.3.33/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 59e3a68f6019..f95f5856bce6 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.3.32";
+  version = "2.3.33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-z5KEhuXwUadria/OChVG2JFgc6NOlVW4SPJxg4wWt04=";
+    hash = "sha256-ArwBN+bB2yAoLbAhPjvBZs0TXtHOb3e/VjzG1xwEqu8=";
   };
 
   build-system = [ setuptools ];
