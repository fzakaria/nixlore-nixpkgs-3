From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simp-sexp: 0.3.2 -> 0.3.3
Date: Wed, 23 Dec 2026 11:11:52 +0000
Message-ID: <606355.patch.f5d1c5055c89@nixpkgs.nixlore.dev>
In-Reply-To: <606355@nixpkgs.nixlore.dev>
References: <606355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606355/commits/f5d1c5055c8900635a8498d4eea11b7a76b4818a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simp-sexp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simp-sexp/default.nix b/pkgs/development/python-modules/simp-sexp/default.nix
index 0ecf39e561b5..3b9cefb193fd 100644
--- a/pkgs/development/python-modules/simp-sexp/default.nix
+++ b/pkgs/development/python-modules/simp-sexp/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "simp-sexp";
-  version = "0.3.2";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "simp_sexp";
     inherit (finalAttrs) version;
-    hash = "sha256-Xo7inlsq4sdyec8OdgFP+uIaVLV7ExWgcAnn1PjkEgs=";
+    hash = "sha256-LcmQWB2beLC6wCEIXUes+b0wVJ7bFN4/IuA57KjSKsE=";
   };
 
   build-system = [ setuptools ];
