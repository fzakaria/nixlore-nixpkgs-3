From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioswitcher: 6.8.0 -> 6.8.1
Date: Thu, 17 Dec 2026 08:35:32 +0000
Message-ID: <603582.patch.84608c94566c@nixpkgs.nixlore.dev>
In-Reply-To: <603582@nixpkgs.nixlore.dev>
References: <603582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603582/commits/84608c94566c8378a439ea3469f0ed1b6935efb4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TomerFi/aioswitcher/compare/6.8.0...6.8.1

Changelog: https://github.com/TomerFi/aioswitcher/releases/tag/6.8.1
---
 pkgs/development/python-modules/aioswitcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 62f63ccd0d39..000a7f3df96d 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioswitcher";
-  version = "6.8.0";
+  version = "6.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TomerFi";
     repo = "aioswitcher";
     tag = finalAttrs.version;
-    hash = "sha256-zt2Re0+5beD9PYHhPKgREWlPX97amhenhuIsNRO4WU0=";
+    hash = "sha256-HWi0J5Udqi+2yVG9fuL0doAcDpP8YRw00HhVoeEj0r4=";
   };
 
   __darwinAllowLocalNetworking = true;
