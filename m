From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plum-dispatch: 2.9.0 -> 2.11.0
Date: Fri, 01 Jan 2027 17:23:38 +0000
Message-ID: <610229.patch.f6a8cfe3b26a@nixpkgs.nixlore.dev>
In-Reply-To: <610229@nixpkgs.nixlore.dev>
References: <610229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610229/commits/f6a8cfe3b26a10501d4fc5beff46c2afaa9ff26a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beartype/plum/compare/v2.9.0...v2.11.0

Changelog: https://github.com/beartype/plum/releases/tag/v2.11.0
---
 pkgs/development/python-modules/plum-dispatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plum-dispatch/default.nix b/pkgs/development/python-modules/plum-dispatch/default.nix
index be24cb29d1b8..b6c14d9f1b6f 100644
--- a/pkgs/development/python-modules/plum-dispatch/default.nix
+++ b/pkgs/development/python-modules/plum-dispatch/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plum-dispatch";
-  version = "2.9.0";
+  version = "2.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beartype";
     repo = "plum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQTM2Op/ymNYu0yCOADI9Is2RutwF+AYmhMLAkMe87s=";
+    hash = "sha256-XN8GRObzm1NddpfiRSMfK05FJxN4tkIf/Iz5/S4jw/w=";
   };
 
   build-system = [
