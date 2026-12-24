From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioairzone: 1.2.1 -> 1.2.2
Date: Thu, 24 Dec 2026 04:09:51 +0000
Message-ID: <606772.patch.2793994da5f1@nixpkgs.nixlore.dev>
In-Reply-To: <606772@nixpkgs.nixlore.dev>
References: <606772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606772/commits/2793994da5f1a4653b90918f0d5d218847869615
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224040951.gbP_Zc2KUyDCKnlOXY0QOBDToXI0X35BXCxcDkr7U-4@z>

---
 pkgs/development/python-modules/aioairzone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone/default.nix b/pkgs/development/python-modules/aioairzone/default.nix
index f31066baa4de..d7ec95043f83 100644
--- a/pkgs/development/python-modules/aioairzone/default.nix
+++ b/pkgs/development/python-modules/aioairzone/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioairzone";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "aioairzone";
     tag = finalAttrs.version;
-    hash = "sha256-hGpfILQewBZgnYJbQn0rSnxHn4lMFEV6ipCh3QojhTo=";
+    hash = "sha256-EBYULmSpYR9/xOtR70urI1NtadTH8a5jHB2nFktAEnw=";
   };
 
   build-system = [ setuptools ];
