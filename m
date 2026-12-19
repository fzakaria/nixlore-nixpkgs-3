From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] python3Packages.sofar-modbus: 0.32.0 -> 0.34.0
Date: Sat, 19 Dec 2026 22:23:50 +0000
Message-ID: <604828.patch.9045188f1536@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/9045188f1536b20c63053201b5fefc0e79d5e08f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222350.v5ER5PbeYgtntPCfCQScT33Qetf71kKugKh3A7RVsQY@z>

Diff: https://github.com/darkrain-nl/sofar-modbus/compare/0.32.0...0.34.0

Changelog: https://github.com/darkrain-nl/sofar-modbus/releases/tag/0.34.0
---
 pkgs/development/python-modules/sofar-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sofar-modbus/default.nix b/pkgs/development/python-modules/sofar-modbus/default.nix
index db7ef7a8daca..6d37eec183f1 100644
--- a/pkgs/development/python-modules/sofar-modbus/default.nix
+++ b/pkgs/development/python-modules/sofar-modbus/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sofar-modbus";
-  version = "0.32.0";
+  version = "0.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darkrain-nl";
     repo = "sofar-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-4E1FpNZNBevcQzR+t3/jEbOUVy2h6+0MtNayHOnyfN8=";
+    hash = "sha256-8oe4Z/zvOQHpAQqMQ5PKMxaC5Zs+rFLsjzZjVX0pzlE=";
   };
 
   nativeBuildInputs = [
