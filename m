From: "Ellis Whitehead" <ellis@ellisw.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] As Pascal Wittmann pointed out, there was a missing description and a few superfluous/confusing commented-out lines
Date: Wed, 01 Oct 2014 07:39:54 +0000
Message-ID: <4347.patch.7a3518fb11ce@nixpkgs.nixlore.dev>
In-Reply-To: <4347@nixpkgs.nixlore.dev>
References: <4347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4347/commits/7a3518fb11cefe4abf80eedd21683728f39a9ec3
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt-0.7/base/menu-cache.nix        | 2 +-
 pkgs/desktops/lxqt-0.7/core/lxqt-about.nix        | 1 -
 pkgs/desktops/lxqt-0.7/core/lxqt-config-randr.nix | 2 --
 3 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/desktops/lxqt-0.7/base/menu-cache.nix b/pkgs/desktops/lxqt-0.7/base/menu-cache.nix
index ffbb46f78a86..893300d54fef 100644
--- a/pkgs/desktops/lxqt-0.7/base/menu-cache.nix
+++ b/pkgs/desktops/lxqt-0.7/base/menu-cache.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "http://www.lxqt.org";
-    #description = "";
+    description = "Library used to read freedesktop.org menus";
     license = stdenv.lib.licenses.lgpl21;
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.ellis ];
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-about.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-about.nix
index 5196d435f039..0fc81cc4d673 100644
--- a/pkgs/desktops/lxqt-0.7/core/lxqt-about.nix
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-about.nix
@@ -2,7 +2,6 @@
 , cmake
 , qt48
 
-#, libqtxdg
 , liblxqt
 }:
 
diff --git a/pkgs/desktops/lxqt-0.7/core/lxqt-config-randr.nix b/pkgs/desktops/lxqt-0.7/core/lxqt-config-randr.nix
index 11354240d31e..95a07e4b9527 100644
--- a/pkgs/desktops/lxqt-0.7/core/lxqt-config-randr.nix
+++ b/pkgs/desktops/lxqt-0.7/core/lxqt-config-randr.nix
@@ -4,8 +4,6 @@
 
 , libX11
 , xrandr
-#, libqtxdg
-#, liblxqt
 }:
 
 stdenv.mkDerivation rec {
