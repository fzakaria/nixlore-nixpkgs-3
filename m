From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.aiohomematic: 2026.11.11 -> 2026.12.12
Date: Thu, 24 Dec 2026 23:04:04 +0000
Message-ID: <607080.patch.6e510a938897@nixpkgs.nixlore.dev>
In-Reply-To: <607080@nixpkgs.nixlore.dev>
References: <607080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607080/commits/6e510a938897d062df21ac94916ceacc91a9d7b7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/aiohomematic/compare/2026.11.11...2026.12.12

Changelog: https://github.com/SukramJ/aiohomematic/blob/2026.12.12/changelog.md
---
 pkgs/development/python-modules/aiohomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index 9a1218f850e1..ee5ff1aa6a05 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic";
-  version = "2026.11.11";
+  version = "2026.12.12";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "aiohomematic";
     tag = finalAttrs.version;
-    hash = "sha256-XkVb1CW+H0lmq06lUm19CjGZtIXOR3U5+QPbAYtoZlQ=";
+    hash = "sha256-JuVWTOCnbCxpeE84aIVGl0XUCBeA32WhfXpADzuyHKA=";
   };
 
   postPatch = ''
