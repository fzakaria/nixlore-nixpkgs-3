From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.developer-disk-image: 0.3.0 -> 0.3.1
Date: Sun, 20 Dec 2026 01:55:21 +0000
Message-ID: <604901.patch.174ed7a8f281@nixpkgs.nixlore.dev>
In-Reply-To: <604901@nixpkgs.nixlore.dev>
References: <604901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604901/commits/174ed7a8f28123c5b1781bc48659ec85948765ea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/doronz88/DeveloperDiskImage/releases/tag/v0.3.1
---
 .../python-modules/developer-disk-image/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/developer-disk-image/default.nix b/pkgs/development/python-modules/developer-disk-image/default.nix
index 431939b240d4..b56d681c9306 100644
--- a/pkgs/development/python-modules/developer-disk-image/default.nix
+++ b/pkgs/development/python-modules/developer-disk-image/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "developer-disk-image";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   # GitHub archive is way too large
   src = fetchPypi {
     pname = "developer_disk_image";
     inherit (finalAttrs) version;
-    hash = "sha256-H7mEHcxc+B5pe24KnBSQnAWcGJPWdbODmKkcCMt7qLw=";
+    hash = "sha256-+tBWCdJ/qRiVBzK0laPVTEmjw/0UhdDzaGWPKXVIZ7M=";
   };
 
   build-system = [
