From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.josepy: 2.3.0 -> 2.4.0
Date: Sat, 12 Dec 2026 15:20:27 +0000
Message-ID: <601400.patch.013d26fc58ec@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/013d26fc58ec7baec76edb3c0dcd6dac77e79773
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152027.oTyXjYNi6YyEIZJ9shFNS1GYJOlwPIIxXqytwM4Q4Ck@z>

Diff: https://github.com/certbot/josepy/compare/v2.3.0...v2.4.0

Changelog: https://github.com/certbot/josepy/blob/v2.4.0/CHANGELOG.rst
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
