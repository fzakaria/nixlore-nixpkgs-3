From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.developer-disk-image: remove meta.mainProgram
Date: Sat, 26 Dec 2026 20:32:24 +0000
Message-ID: <607759.patch.df5ae755fb3e@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/df5ae755fb3ea7c19bf4cec7f2988ed57041f1ce
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/developer-disk-image/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/developer-disk-image/default.nix b/pkgs/development/python-modules/developer-disk-image/default.nix
index 15eed98d301c..c216697aa6f6 100644
--- a/pkgs/development/python-modules/developer-disk-image/default.nix
+++ b/pkgs/development/python-modules/developer-disk-image/default.nix
@@ -39,7 +39,6 @@ buildPythonPackage (finalAttrs: {
     description = "Download DeveloperDiskImage ans Personalized images from GitHub";
     homepage = "https://github.com/doronz88/DeveloperDiskImage";
     license = lib.licenses.mit;
-    mainProgram = "developer_disk_image";
     maintainers = [ lib.maintainers.dotlambda ];
   };
 })
