From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdf: 7.4.0 -> 7.4.1
Date: Thu, 17 Dec 2026 22:21:55 +0000
Message-ID: <603972.patch.c3ccc7a649ea@nixpkgs.nixlore.dev>
In-Reply-To: <603972@nixpkgs.nixlore.dev>
References: <603972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603972/commits/c3ccc7a649eab1b8b83459e78eb4e4721eb90af8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/7.4.0...7.4.1

Changelog: https://github.com/py-pdf/pypdf/blob/7.4.1/CHANGELOG.md
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index b3be6960a98a..ad395ebfa1aa 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "7.4.0";
+  version = "7.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-Ps+dbIDkloQbt84XnCN77AvBz0G8164stRE8lociELE=";
+    hash = "sha256-rtP2bQyj4qJlB9vNVxnRtCEVIivBKTlx7dc3zQZUFL0=";
   };
 
   outputs = [
