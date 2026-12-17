From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261213 -> 1.1.2.20261216
Date: Thu, 17 Dec 2026 07:31:21 +0000
Message-ID: <603546.patch.87da09e5c3e8@nixpkgs.nixlore.dev>
In-Reply-To: <603546@nixpkgs.nixlore.dev>
References: <603546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603546/commits/87da09e5c3e8f730e5be5d9406ac1f09b77e4ce0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261216-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 78630d023de7..0d87077a107f 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261213";
+  version = "1.1.2.20261216";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Eo9+d7ajBAsy2wAJc6WbC2LkXMFWDtOiff6AJlITRSY=";
+    hash = "sha256-KGjzloes/6Kk44BUbMeczCp2qnE5uBKHO436GCX6brA=";
   };
 
   postPatch = ''
