From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-docutils: 0.22.3.20260724 -> 0.23.2.20261219
Date: Mon, 27 Jul 2026 14:31:09 +0000
Message-ID: <546322.patch.48dbf8dbb5e5@nixpkgs.nixlore.dev>
In-Reply-To: <546322@nixpkgs.nixlore.dev>
References: <546322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546322/commits/48dbf8dbb5e5dc9b6bdb2f297fb2fd1eb2b087f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-docutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-docutils/default.nix b/pkgs/development/python-modules/types-docutils/default.nix
index f1448a31abca..8ed755ec6e97 100644
--- a/pkgs/development/python-modules/types-docutils/default.nix
+++ b/pkgs/development/python-modules/types-docutils/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-docutils";
-  version = "0.22.3.20260724";
+  version = "0.23.2.20261219";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_docutils";
     inherit (finalAttrs) version;
-    hash = "sha256-AiPOh/m4MxpaOnx4MugoAz0onaa4eKDc+8dMMOxYhQ4=";
+    hash = "sha256-qOo04+2qp/g2y2Zr9EzUHDASemVc05jmm+BBi7e6DI8=";
   };
 
   build-system = [ setuptools ];
