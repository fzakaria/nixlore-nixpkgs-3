From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.python-multipart: 0.0.36 -> 0.0.37
Date: Mon, 21 Dec 2026 06:14:01 +0000
Message-ID: <605356.patch.cddbcb1275c7@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/cddbcb1275c7c5c98ea36389ae1d23ccd27b1edc
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kludex/python-multipart/compare/0.0.36...0.0.37

Changelog: https://github.com/Kludex/python-multipart/blob/0.0.37/CHANGELOG.md
---
 pkgs/development/python-modules/python-multipart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
index b3658291ba78..5d4ff79ec1c6 100644
--- a/pkgs/development/python-modules/python-multipart/default.nix
+++ b/pkgs/development/python-modules/python-multipart/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-multipart";
-  version = "0.0.36";
+  version = "0.0.37";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kludex";
     repo = "python-multipart";
     tag = finalAttrs.version;
-    hash = "sha256-lMaecjnvVHa4fNgaHfAxHvisKIrxr6tvCJfS7QYq6sg=";
+    hash = "sha256-rWpwhI7KKMape1fmYCcc+MON2HEZi5RaWVC2uvYQe9g=";
   };
 
   build-system = [
