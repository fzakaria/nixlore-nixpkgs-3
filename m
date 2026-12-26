From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.developer-disk-image: fix license
Date: Sat, 26 Dec 2026 20:31:55 +0000
Message-ID: <607759.patch.e3e7aa25b5cc@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/e3e7aa25b5ccf0018add53c80276312350247c19
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project was relicensed in https://github.com/doronz88/DeveloperDiskImage/pull/37.
---
 .../development/python-modules/developer-disk-image/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/developer-disk-image/default.nix b/pkgs/development/python-modules/developer-disk-image/default.nix
index b56d681c9306..15eed98d301c 100644
--- a/pkgs/development/python-modules/developer-disk-image/default.nix
+++ b/pkgs/development/python-modules/developer-disk-image/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/doronz88/DeveloperDiskImage/releases/tag/v${finalAttrs.version}";
     description = "Download DeveloperDiskImage ans Personalized images from GitHub";
     homepage = "https://github.com/doronz88/DeveloperDiskImage";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.mit;
     mainProgram = "developer_disk_image";
     maintainers = [ lib.maintainers.dotlambda ];
   };
