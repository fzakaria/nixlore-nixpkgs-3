From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdf: 7.4.1 -> 7.4.2
Date: Sun, 20 Dec 2026 01:37:31 +0000
Message-ID: <604894.patch.9593aa921b35@nixpkgs.nixlore.dev>
In-Reply-To: <604894@nixpkgs.nixlore.dev>
References: <604894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604894/commits/9593aa921b353de4e58c3efe9d1aea2193580df8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/7.4.1...7.4.2

Changelog: https://github.com/py-pdf/pypdf/blob/7.4.2/CHANGELOG.md
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index ad395ebfa1aa..91132cdd162c 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "7.4.1";
+  version = "7.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-rtP2bQyj4qJlB9vNVxnRtCEVIivBKTlx7dc3zQZUFL0=";
+    hash = "sha256-j7Ztj0/COucuTYX+Ma7t3Xy5M0Z8morI/1kg3kWOWXc=";
   };
 
   outputs = [
