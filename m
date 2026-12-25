From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpdf: 12.4.3 -> 12.4.4
Date: Fri, 25 Dec 2026 20:57:46 +0000
Message-ID: <607392.patch.63ca2faeaa6b@nixpkgs.nixlore.dev>
In-Reply-To: <607392@nixpkgs.nixlore.dev>
References: <607392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607392/commits/63ca2faeaa6b9ba3f88b4aec9a8f0a23670375b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qpdf/qpdf/compare/v12.4.3...v12.4.4

Changelog: https://qpdf.readthedocs.io/en/12.4/release-notes.html
---
 pkgs/by-name/qp/qpdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index d4a374747399..ba781be7687f 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qpdf";
-  version = "12.4.3";
+  version = "12.4.4";
 
   src = fetchFromGitHub {
     owner = "qpdf";
     repo = "qpdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tbuJFs6vcWAK7bT4j0t5jlPf/sylWgC/WLRJHaIpKjs=";
+    hash = "sha256-yys12H9oODIZQu0z1pTu0mbO5kz3fErZwoiR96DiuVQ=";
   };
 
   outputs = [
