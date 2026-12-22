From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uvloop: 0.23.0 -> 0.24.0
Date: Tue, 22 Dec 2026 16:36:40 +0000
Message-ID: <606022.patch.8d3f7faa5caa@nixpkgs.nixlore.dev>
In-Reply-To: <606022@nixpkgs.nixlore.dev>
References: <606022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606022/commits/8d3f7faa5caaa5a0219c86e240e4dacb3144c308
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/MagicStack/uvloop/releases/tag/v0.24.0
---
 pkgs/development/python-modules/uvloop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 2073bd1e8fc9..5abfac298a37 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "uvloop";
-  version = "0.23.0";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MagicStack";
     repo = "uvloop";
     tag = "v${version}";
-    hash = "sha256-EfRhUx701JO0DR2VWKtCqjK5sbDwWc/6hW+mTcEWqQE=";
+    hash = "sha256-1wSUP4gGTep8z42YqhU0+CYcG746ulG+HNFOEpSUGJ8=";
   };
 
   postPatch = ''
