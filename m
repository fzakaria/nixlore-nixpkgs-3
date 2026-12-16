From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.passlib: 1.9.5 -> 1.9.6
Date: Wed, 16 Dec 2026 17:31:58 +0000
Message-ID: <603293.patch.bbaff5380c12@nixpkgs.nixlore.dev>
In-Reply-To: <603293@nixpkgs.nixlore.dev>
References: <603293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603293/commits/bbaff5380c1253f82e83f5a478a6672137122e3f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/notypecheck/passlib/compare/1.9.5...1.9.6

Changelog: https://github.com/notypecheck/passlib/blob/1.9.6/CHANGELOG.md
---
 pkgs/development/python-modules/passlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/passlib/default.nix b/pkgs/development/python-modules/passlib/default.nix
index 390d68f13336..36f88eda7ebb 100644
--- a/pkgs/development/python-modules/passlib/default.nix
+++ b/pkgs/development/python-modules/passlib/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "passlib";
-  version = "1.9.5";
+  version = "1.9.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notypecheck";
     repo = "passlib";
     tag = finalAttrs.version;
-    hash = "sha256-ALXjKFnejhopHI3I3MOk9o5NNLeP3KI2sJVgKa5R9zs=";
+    hash = "sha256-u3Gv+RRseAQGmCzz7wYArQnJ3X/gsHAZjfvMUQyNLdQ=";
   };
 
   build-system = [ hatchling ];
