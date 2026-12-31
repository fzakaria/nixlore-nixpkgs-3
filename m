From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/74] python3Packages.ocrmypdf: 17.16.0 -> 17.16.1
Date: Thu, 31 Dec 2026 04:00:11 +0000
Message-ID: <609704.patch.e7a180e16318@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/e7a180e1631899cdced607588f1c8188b33b77a2
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ocrmypdf/OCRmyPDF/compare/v17.16.0...v17.16.1

Changelog: https://github.com/ocrmypdf/OCRmyPDF/blob/v17.16.1/docs/releasenotes/version17.md
---
 pkgs/development/python-modules/ocrmypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index 0e7830f8647b..3d500bb9df28 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ocrmypdf";
-  version = "17.16.0";
+  version = "17.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ocrmypdf";
     repo = "OCRmyPDF";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H+mXJmUQTALZJUA0UMSMJWiY+DVTg0bS/+Ybu3dKQ+A=";
+    hash = "sha256-5WXqPNU1kCBpSdu4hHSKGWf6e287YtjNuWDNoaoYih0=";
   };
 
   patches = [
