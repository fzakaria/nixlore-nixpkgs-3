From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-colorama: 0.4.15.20260508 -> 0.4.15.20261216
Date: Thu, 24 Dec 2026 08:08:02 +0000
Message-ID: <606811.patch.015fba89cf13@nixpkgs.nixlore.dev>
In-Reply-To: <606811@nixpkgs.nixlore.dev>
References: <606811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606811/commits/015fba89cf137318c1db4706fe8cafbd35583d81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-colorama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-colorama/default.nix b/pkgs/development/python-modules/types-colorama/default.nix
index 270299e73935..9aea6f79aaeb 100644
--- a/pkgs/development/python-modules/types-colorama/default.nix
+++ b/pkgs/development/python-modules/types-colorama/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-colorama";
-  version = "0.4.15.20260508";
+  version = "0.4.15.20261216";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_colorama";
     inherit (finalAttrs) version;
-    hash = "sha256-OokWA55XRSvSH1fmdOHyIcqeTzGYk8Xju9N7hFwn2OY=";
+    hash = "sha256-rcXGPcOULMS0XNroMrh/JeximZhmCTcxbnMyGw18ILs=";
   };
 
   build-system = [ setuptools ];
