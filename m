From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.pyotp: 2.10.0 -> 2.12.4
Date: Sat, 12 Dec 2026 15:19:55 +0000
Message-ID: <601400.patch.95d86825a244@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/95d86825a2446a38d75766e4804ffa3323de085a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151955.8eGx0DgZL3sb5adpu32ZnTycDcBqTcit79qvjfN_RU0@z>

Diff: https://github.com/pyauth/pyotp/compare/v2.10.0...v2.12.4

Changelog: https://github.com/pyauth/pyotp/blob/v2.12.4/Changes.rst
---
 pkgs/development/python-modules/pyotp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyotp/default.nix b/pkgs/development/python-modules/pyotp/default.nix
index be2a66a992cd..77ca2c4a0e9d 100644
--- a/pkgs/development/python-modules/pyotp/default.nix
+++ b/pkgs/development/python-modules/pyotp/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyotp";
-  version = "2.10.0";
+  version = "2.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyauth";
     repo = "pyotp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ol7I3bj2bffKnO0r4VBOy/NvvK4pKbIul4FFlmF+wQU=";
+    hash = "sha256-A7bKutavleVOReBmS19YJWtE/k3YGR30Un46KZvAoRE=";
   };
 
   build-system = [
