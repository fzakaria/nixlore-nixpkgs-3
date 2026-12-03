From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvesync: 3.5.1 -> 3.6.0
Date: Thu, 03 Dec 2026 08:38:37 +0000
Message-ID: <596988.patch.e37bb5839a28@nixpkgs.nixlore.dev>
In-Reply-To: <596988@nixpkgs.nixlore.dev>
References: <596988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596988/commits/e37bb5839a28a005efd7b0cd9c0e70f34308f6ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/webdjoe/pyvesync/compare/3.5.1...3.6.0

Changelog: https://github.com/webdjoe/pyvesync/releases/tag/3.6.0
---
 pkgs/development/python-modules/pyvesync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvesync/default.nix b/pkgs/development/python-modules/pyvesync/default.nix
index daf7f6f0c804..edcdfc531e0b 100644
--- a/pkgs/development/python-modules/pyvesync/default.nix
+++ b/pkgs/development/python-modules/pyvesync/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvesync";
-  version = "3.5.1";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "webdjoe";
     repo = "pyvesync";
     tag = finalAttrs.version;
-    hash = "sha256-rq21Rbs3grD9IeyqAGYPKDnoMs4YcCc9ul3HtrPsCiY=";
+    hash = "sha256-TEV9My7PtDkAYd+/xLKdYpQpD0X0eAFGxSY/XjcJ6Ck=";
   };
 
   build-system = [ setuptools ];
