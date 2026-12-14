From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261209 -> 1.1.2.20261213
Date: Mon, 14 Dec 2026 09:17:45 +0000
Message-ID: <602247.patch.6142a5330399@nixpkgs.nixlore.dev>
In-Reply-To: <602247@nixpkgs.nixlore.dev>
References: <602247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602247/commits/6142a5330399304d0ded393631cca59c61b8a36d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261213-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 46ce23167f57..78630d023de7 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261209";
+  version = "1.1.2.20261213";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-dxOVCOv48wKJhQ7xET9FS26jfHcMLdOeqrCwqXg5T+k=";
+    hash = "sha256-Eo9+d7ajBAsy2wAJc6WbC2LkXMFWDtOiff6AJlITRSY=";
   };
 
   postPatch = ''
