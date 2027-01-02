From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.aiohomematic-config: 2026.12.0 -> 2026.12.2
Date: Sat, 02 Jan 2027 05:24:02 +0000
Message-ID: <610441.patch.8f1a8b65996e@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/8f1a8b65996e56c6f53a63427d71597bbf0136c2
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sukramj/aiohomematic-config/compare/2026.12.0...2026.12.2

Changelog: https://github.com/sukramj/aiohomematic-config/blob/2026.12.2/changelog.md
---
 .../python-modules/aiohomematic-config/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic-config/default.nix b/pkgs/development/python-modules/aiohomematic-config/default.nix
index 75b836021763..1fe80dcb1fd1 100644
--- a/pkgs/development/python-modules/aiohomematic-config/default.nix
+++ b/pkgs/development/python-modules/aiohomematic-config/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic-config";
-  version = "2026.12.0";
+  version = "2026.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sukramj";
     repo = "aiohomematic-config";
     tag = finalAttrs.version;
-    hash = "sha256-reRct286m4PuJPleC3jWWX1vvuefzIUEZd4w5lZj8o8=";
+    hash = "sha256-aHr0xjU4B2Scmg2LoOVWhAuhUAGJVhTK14iv4fMawr4=";
   };
 
   build-system = [ setuptools ];
