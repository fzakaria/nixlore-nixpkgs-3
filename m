From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyroute2: 0.9.7 -> 0.9.8
Date: Mon, 14 Dec 2026 20:27:32 +0000
Message-ID: <602469.patch.f2c0672134de@nixpkgs.nixlore.dev>
In-Reply-To: <602469@nixpkgs.nixlore.dev>
References: <602469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602469/commits/f2c0672134de4d89d6fac44e2bdcbb8db104745e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/svinota/pyroute2/compare/0.9.7...0.9.8

Changelog: https://github.com/svinota/pyroute2/blob/0.9.8/CHANGELOG.rst
---
 pkgs/development/python-modules/pyroute2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyroute2/default.nix b/pkgs/development/python-modules/pyroute2/default.nix
index e4202a3c8fbe..52e456cca5ae 100644
--- a/pkgs/development/python-modules/pyroute2/default.nix
+++ b/pkgs/development/python-modules/pyroute2/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyroute2";
-  version = "0.9.7";
+  version = "0.9.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "svinota";
     repo = "pyroute2";
     tag = finalAttrs.version;
-    hash = "sha256-vMgEsYChuHc1FjgcEuxpWOMtIvYRvzQvRppivOU9Pvg=";
+    hash = "sha256-lFlm2gOtf3P/XJkLiIvAyWNOcB7bDGNU4GCA/9dpQ1M=";
   };
 
   build-system = [ setuptools ];
