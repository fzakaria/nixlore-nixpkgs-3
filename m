From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.baize: 0.23.1 -> 0.24.0
Date: Fri, 25 Dec 2026 21:16:50 +0000
Message-ID: <607400.patch.7e620b5cf0c1@nixpkgs.nixlore.dev>
In-Reply-To: <607400@nixpkgs.nixlore.dev>
References: <607400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607400/commits/7e620b5cf0c159a6ec64fc128bb58d94336435b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225211650.un8-J1AtIowKUDgwJxbQvTXZ1FJ7wbgY2NOeOxEQwWM@z>

Diff: https://github.com/abersheeran/baize/compare/v0.23.1...v0.24.0
---
 pkgs/development/python-modules/baize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/baize/default.nix b/pkgs/development/python-modules/baize/default.nix
index 6515876e7897..22562798991a 100644
--- a/pkgs/development/python-modules/baize/default.nix
+++ b/pkgs/development/python-modules/baize/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "baize";
-  version = "0.23.1";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abersheeran";
     repo = "baize";
     tag = "v${version}";
-    hash = "sha256-TclyTLqJ+r9Spg6VgmsqhhVj/Mp/HqFrkXjZy5f2BR0=";
+    hash = "sha256-7K94mrU/OrQOF0UOTeuOUmIDo7k6lzNXT6pEV4EV8w4=";
   };
 
   build-system = [
