From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.credsweeper: 1.21.0 -> 1.21.2
Date: Thu, 05 Nov 2026 21:32:01 +0000
Message-ID: <583792.patch.e93f282ef567@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/e93f282ef567087c3180fd9ae9deb2f4cf487bcb
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Samsung/CredSweeper/compare/v1.21.0...v1.21.2

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.21.2
---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index 3d4ff75bd04e..11c440fefb09 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.21.0";
+  version = "1.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1sdVGIVj/ZVojsTpA1FiE4ZD5yI1NlprHIs8b+Pznlk=";
+    hash = "sha256-Vb1pHCPhaOsaF6o9LDO5Ng+11XqEFaFVLa9LsbrOacI=";
   };
 
   build-system = [ hatchling ];
