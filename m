From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypalazzetti: 0.2.1 -> 0.3.0
Date: Thu, 17 Dec 2026 09:11:24 +0000
Message-ID: <603597.patch.86e56d7a55eb@nixpkgs.nixlore.dev>
In-Reply-To: <603597@nixpkgs.nixlore.dev>
References: <603597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603597/commits/86e56d7a55eb13e1488b955fcc42402b7bff6fa4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dotvav/py-palazzetti-api/compare/v0.2.1...v0.3.0

Changelog: https://github.com/dotvav/py-palazzetti-api/blob/refs/tags/v0.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/pypalazzetti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
index 4bc74835ebea..e3ff657bea84 100644
--- a/pkgs/development/python-modules/pypalazzetti/default.nix
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pypalazzetti";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dotvav";
     repo = "py-palazzetti-api";
     tag = "v${version}";
-    hash = "sha256-t4mTCJZny6FkG1Mz6lKJqJf95yhNq9u6BGSZX/679ls=";
+    hash = "sha256-0qMTQiA+K0Xx6wZrUun/Bf2vbGWjYQzYzIzK1SzAiBc=";
   };
 
   build-system = [ setuptools ];
