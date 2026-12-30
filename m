From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aiohomematic: 2026.12.12 -> 2026.12.14
Date: Wed, 30 Dec 2026 19:46:27 +0000
Message-ID: <609552.patch.24a9db45a824@nixpkgs.nixlore.dev>
In-Reply-To: <609552@nixpkgs.nixlore.dev>
References: <609552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609552/commits/24a9db45a824162bb857643bd4a21f69fc0c77e6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/aiohomematic/compare/2026.12.12...2026.12.14

Changelog: https://github.com/SukramJ/aiohomematic/blob/2026.12.14/changelog.md
---
 pkgs/development/python-modules/aiohomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index ee5ff1aa6a05..740e070dfd18 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic";
-  version = "2026.12.12";
+  version = "2026.12.14";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "aiohomematic";
     tag = finalAttrs.version;
-    hash = "sha256-JuVWTOCnbCxpeE84aIVGl0XUCBeA32WhfXpADzuyHKA=";
+    hash = "sha256-42IqC6VdHa/NTl+ENxp1h55dKBEQ1cRFsaoePJpDVmQ=";
   };
 
   postPatch = ''
