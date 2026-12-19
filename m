From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] python3Packages.pysmarty2: 0.10.3 -> 0.10.4
Date: Sat, 19 Dec 2026 22:23:46 +0000
Message-ID: <604828.patch.d07be425b23b@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/d07be425b23b9127d2fcd984db869e9d6b7281d4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222346.rHce19wfz1gAFeK7rAA9SSg5tVQumCAFhYr3HMyq7FA@z>

Diff: https://github.com/martinssipenko/pysmarty2/compare/v0.10.3...v0.10.4
---
 pkgs/development/python-modules/pysmarty2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmarty2/default.nix b/pkgs/development/python-modules/pysmarty2/default.nix
index 765dcd9ee2aa..c08aa8284975 100644
--- a/pkgs/development/python-modules/pysmarty2/default.nix
+++ b/pkgs/development/python-modules/pysmarty2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pysmarty2";
-  version = "0.10.3";
+  version = "0.10.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "martinssipenko";
     repo = "pysmarty2";
     tag = "v${version}";
-    hash = "sha256-an66TysXGPfKq9bPozwLM3M9E2sq3CC1if/uc47Ns5w=";
+    hash = "sha256-iroW9UYYHAyKqD67P3OoVuYjSxyamuz6R3GLrYOoq8E=";
   };
 
   build-system = [ setuptools ];
