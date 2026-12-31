From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chameleon: 4.6.0 -> 4.6.1
Date: Thu, 31 Dec 2026 03:06:13 +0000
Message-ID: <609691.patch.18fac733be71@nixpkgs.nixlore.dev>
In-Reply-To: <609691@nixpkgs.nixlore.dev>
References: <609691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609691/commits/18fac733be718696f52f85799ecffa6025ed3148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/malthe/chameleon/compare/4.6.0...4.6.1

Changelog: https://github.com/malthe/chameleon/blob/4.6.1/CHANGES.rst
---
 pkgs/development/python-modules/chameleon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chameleon/default.nix b/pkgs/development/python-modules/chameleon/default.nix
index a84e25d55e48..bb11369cfb9f 100644
--- a/pkgs/development/python-modules/chameleon/default.nix
+++ b/pkgs/development/python-modules/chameleon/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "chameleon";
-  version = "4.6.0";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "malthe";
     repo = "chameleon";
     tag = version;
-    hash = "sha256-zCEM5yl8Y11FbexD7veS9bFJgm30L6fsTde59m2t1ec=";
+    hash = "sha256-6DiVMfpMBlD81wVo8WR7rraX3IouaR/84eop0WWhexk=";
   };
 
   build-system = [ setuptools ];
