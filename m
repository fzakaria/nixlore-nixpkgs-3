From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] qt6.qtquick3dphysics: remove unused arguments
Date: Sun, 09 Aug 2026 12:12:14 +0000
Message-ID: <550761.patch.ebe8d07bd804@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/ebe8d07bd8040dcad2ea52e67e41c1f3bc19346e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121214.zM7wDKFv7tkzW02xQKgIJEEUvlIy47-EbTxLPoN5sCM@z>

---
 pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
index b49c286f9df0..238868a7d6d1 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
@@ -1,7 +1,5 @@
 {
   qtModule,
-  lib,
-  stdenv,
   qtbase,
   qtquick3d,
 }:
