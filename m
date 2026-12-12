From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python313Packages.backports-zstd: 1.8.1 -> 1.9.0
Date: Sat, 12 Dec 2026 15:20:29 +0000
Message-ID: <601400.patch.b8d40e4098d5@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/b8d40e4098d57ce1d557ec9654796d86cdbac394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152029.M5XpZMR-oQ6QAuoTzdAQkPot8xsG3dY1I8xqzUSdRJg@z>

Diff: https://github.com/rogdham/backports.zstd/compare/v1.8.1...v1.9.0

Changelog: https://github.com/rogdham/backports.zstd/blob/v1.9.0/CHANGELOG.md
---
 pkgs/development/python-modules/backports-zstd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backports-zstd/default.nix b/pkgs/development/python-modules/backports-zstd/default.nix
index 0e0ac05775bc..695f8e779985 100644
--- a/pkgs/development/python-modules/backports-zstd/default.nix
+++ b/pkgs/development/python-modules/backports-zstd/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "backports-zstd";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       rm -r "$out/src/c/zstd"
     '';
-    hash = "sha256-X2zpyou5jPcxyPK3OSuoc6qGt1VyGx1SLGwU/p6SDho=";
+    hash = "sha256-Lv7VTaBoyvUXAYrKTlgTttYDjEVUDa6tqQio9WkPHzk=";
   };
 
   postPatch = ''
