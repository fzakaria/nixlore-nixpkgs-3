From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plugwise: 1.17.1 -> 1.17.2
Date: Fri, 25 Dec 2026 08:52:30 +0000
Message-ID: <607149.patch.20213eed78a0@nixpkgs.nixlore.dev>
In-Reply-To: <607149@nixpkgs.nixlore.dev>
References: <607149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607149/commits/20213eed78a0cfdacd6ca145389bc51ce6c694b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/plugwise/python-plugwise/compare/v1.17.1...v1.17.2

Changelog: https://github.com/plugwise/python-plugwise/releases/tag/v1.17.2
---
 pkgs/development/python-modules/plugwise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plugwise/default.nix b/pkgs/development/python-modules/plugwise/default.nix
index 90e2027c8ed7..7d0f1bc62b85 100644
--- a/pkgs/development/python-modules/plugwise/default.nix
+++ b/pkgs/development/python-modules/plugwise/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plugwise";
-  version = "1.17.1";
+  version = "1.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plugwise";
     repo = "python-plugwise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G9580CSCibozQyoio6cTPlja4fEl9Mipug2kTaHsYBQ=";
+    hash = "sha256-WVL0vufpOeOYVmOYFjE6iZbcBX+sr+7fq8mMr2C4boI=";
   };
 
   postPatch = ''
