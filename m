From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.josepy: 2.3.0 -> 2.4.0
Date: Tue, 15 Dec 2026 23:22:46 +0000
Message-ID: <602993.patch.87bdf632a569@nixpkgs.nixlore.dev>
In-Reply-To: <602993@nixpkgs.nixlore.dev>
References: <602993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602993/commits/87bdf632a569546315456f755d3b9fefc219244f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/certbot/josepy/compare/v2.3.0...v2.4.0

Changelog: https://github.com/certbot/josepy/blob/v2.4.0/CHANGELOG.rst
(cherry picked from commit 013d26fc58ec7baec76edb3c0dcd6dac77e79773)
---
 pkgs/development/python-modules/josepy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/josepy/default.nix b/pkgs/development/python-modules/josepy/default.nix
index 17ae245b5689..d541bc01c53b 100644
--- a/pkgs/development/python-modules/josepy/default.nix
+++ b/pkgs/development/python-modules/josepy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "josepy";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "certbot";
     repo = "josepy";
     tag = "v${version}";
-    hash = "sha256-7pyJ7DP4mB94MuuoJQ1Leb2LQINiqFSISIVwfPWZ9OA=";
+    hash = "sha256-DHuBUOlJk8c/gp5sIvujpNBiHcCaCWr44RZKNDTQ8kg=";
   };
 
   build-system = [ poetry-core ];
