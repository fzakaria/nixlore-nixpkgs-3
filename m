From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tidalapi: 0.8.11 -> 0.9.0
Date: Sun, 27 Dec 2026 15:11:11 +0000
Message-ID: <608092.patch.e494dc35934e@nixpkgs.nixlore.dev>
In-Reply-To: <608092@nixpkgs.nixlore.dev>
References: <608092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608092/commits/e494dc35934eaf909577a6576545a2db317c9165
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tidalapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index 16f5e06b7c0f..469f3f78c4d2 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -13,14 +13,14 @@
 }:
 buildPythonPackage rec {
   pname = "tidalapi";
-  version = "0.8.11";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EbbLabs";
     repo = "python-tidal";
     tag = "v${version}";
-    hash = "sha256-5IGMSiDwEGCnMtTARmx8Z9nfc3BaCe6z32m5j2FFBAI=";
+    hash = "sha256-2QGpl56Ll0MAbpSNhT/eHNgAbjIG/b4bm29qEDN5fPw=";
   };
 
   build-system = [
