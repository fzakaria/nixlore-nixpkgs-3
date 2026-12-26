From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyeconet: 0.3.3 -> 0.3.4
Date: Sat, 26 Dec 2026 13:44:27 +0000
Message-ID: <607644.patch.bbfc13f44c67@nixpkgs.nixlore.dev>
In-Reply-To: <607644@nixpkgs.nixlore.dev>
References: <607644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607644/commits/bbfc13f44c6747a6a1c2da6e989d53283fa5065f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/w1ll1am23/pyeconet/compare/v0.3.3...v0.3.4

Changelog: https://github.com/w1ll1am23/pyeconet/releases/tag/v0.3.4
---
 pkgs/development/python-modules/pyeconet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyeconet/default.nix b/pkgs/development/python-modules/pyeconet/default.nix
index 46738645d4d6..55a3a2c5f012 100644
--- a/pkgs/development/python-modules/pyeconet/default.nix
+++ b/pkgs/development/python-modules/pyeconet/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyeconet";
-  version = "0.3.3";
+  version = "0.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "w1ll1am23";
     repo = "pyeconet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ip0hDzu37P7Jk+Dpcw08pt8t06ZGLOMGsudEXdbyBUI=";
+    hash = "sha256-f4WWpgYrBCuDyBmabwpeYNlt3d4dS5+dGkUuj2mSqcA=";
   };
 
   build-system = [ setuptools ];
