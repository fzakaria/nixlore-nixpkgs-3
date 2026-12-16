From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dwdwfsapi: 1.2.0 -> 1.2.1
Date: Wed, 16 Dec 2026 19:44:03 +0000
Message-ID: <603379.patch.403cbb5650de@nixpkgs.nixlore.dev>
In-Reply-To: <603379@nixpkgs.nixlore.dev>
References: <603379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603379/commits/403cbb5650de553eb86b0d584c28ff287f783943
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216194403.hZ_YoNwTDJaZ6ctLoY1HoXLZ3UWOGT3SPG6li1cblsQ@z>

---
 pkgs/development/python-modules/dwdwfsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dwdwfsapi/default.nix b/pkgs/development/python-modules/dwdwfsapi/default.nix
index 32543d936501..b2335bd33f44 100644
--- a/pkgs/development/python-modules/dwdwfsapi/default.nix
+++ b/pkgs/development/python-modules/dwdwfsapi/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "dwdwfsapi";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Xj1SUPmtZ773+trXkdvZK+uUF1+wmUnMlRltsCmhtCM=";
+    hash = "sha256-NuXpSZS8a9kte5b32Nf1hkr2Q4pRputVOdlXICQ7r+I=";
   };
 
   build-system = [ hatchling ];
