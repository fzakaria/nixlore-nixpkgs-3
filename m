From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.aiohomematic-config: 2026.11.1 -> 2026.12.0
Date: Thu, 24 Dec 2026 23:04:05 +0000
Message-ID: <607080.patch.af6873fd08b6@nixpkgs.nixlore.dev>
In-Reply-To: <607080@nixpkgs.nixlore.dev>
References: <607080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607080/commits/af6873fd08b64e2e3649183fdf358baa33ae765c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sukramj/aiohomematic-config/compare/2026.11.1...2026.12.0

Changelog: https://github.com/sukramj/aiohomematic-config/blob/2026.12.0/changelog.md
---
 .../python-modules/aiohomematic-config/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic-config/default.nix b/pkgs/development/python-modules/aiohomematic-config/default.nix
index 96e75c6a3215..75b836021763 100644
--- a/pkgs/development/python-modules/aiohomematic-config/default.nix
+++ b/pkgs/development/python-modules/aiohomematic-config/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic-config";
-  version = "2026.11.1";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sukramj";
     repo = "aiohomematic-config";
     tag = finalAttrs.version;
-    hash = "sha256-KEEeTEz/5+QEk8IM6ZOGLuIC6MR8xrnntg3ef4mmc9M=";
+    hash = "sha256-reRct286m4PuJPleC3jWWX1vvuefzIUEZd4w5lZj8o8=";
   };
 
   build-system = [ setuptools ];
