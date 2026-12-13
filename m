From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.pikepdf: 10.18.3 -> 10.18.4
Date: Sun, 13 Dec 2026 23:21:31 +0000
Message-ID: <602114.patch.d82a905c3ed1@nixpkgs.nixlore.dev>
In-Reply-To: <602114@nixpkgs.nixlore.dev>
References: <602114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602114/commits/d82a905c3ed1c0718e99c9ed54776ccf62c23c3c
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pikepdf/pikepdf/compare/v10.18.3...v10.18.4

Changelog: https://github.com/pikepdf/pikepdf/blob/v10.18.4/docs/releasenotes/version10.md
---
 pkgs/development/python-modules/pikepdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index 437f3723ce1b..3bddc6eb011b 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pikepdf";
-  version = "10.18.3";
+  version = "10.18.4";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-2JssGs0Q65rYmFhE46BHPmyrnvGFQF+fJEc6fbbKmxc=";
+    hash = "sha256-X2M9ph3UbdrAvIxW2nec2PIbFQzPESvNLZgtIMsl/K4=";
   };
 
   patches = [
