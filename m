From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libcst: 1.9.0 -> 1.10.0
Date: Sat, 19 Dec 2026 00:41:25 +0000
Message-ID: <604462.patch.66ca1bebe562@nixpkgs.nixlore.dev>
In-Reply-To: <604462@nixpkgs.nixlore.dev>
References: <604462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604462/commits/66ca1bebe562f2294babf3a1d94011b36662ec30
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Instagram/LibCST/compare/v1.9.0...v1.10.0

Changelog: https://github.com/Instagram/LibCST/blob/v1.10.0/CHANGELOG.md
---
 pkgs/development/python-modules/libcst/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
index 09d38f8071e2..6111ddd54389 100644
--- a/pkgs/development/python-modules/libcst/default.nix
+++ b/pkgs/development/python-modules/libcst/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "libcst";
-  version = "1.9.0";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Instagram";
     repo = "LibCST";
     tag = "v${version}";
-    hash = "sha256-f3PtOTxf8AN55OF/M8QGv+ld0s+myOcLKQLVzl+6ONI=";
+    hash = "sha256-g88/bZ6B1KlbKh8BskUKVSzrOM6d+j8GVk/8oxIEuAk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -37,7 +37,7 @@ buildPythonPackage rec {
       src
       cargoRoot
       ;
-    hash = "sha256-juw/HILGZcGoicqzPXxliMGSGno5iBnYf5/9lgnc4rQ=";
+    hash = "sha256-t2PEENk93oDr6pLDerePm1tbpn0TKvxWC3ssQZlnl/0=";
   };
 
   cargoRoot = "native";
