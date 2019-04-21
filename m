From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nixos/deepin: add deepin-screenshot dbus service
Date: Sun, 21 Apr 2019 00:56:58 +0000
Message-ID: <59943.patch.9a1890cafbac@nixpkgs.nixlore.dev>
In-Reply-To: <59943@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943/commits/9a1890cafbaccee378ce1be73c3be386ff4b75d0
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index f01b6e59e2d9..45098cd783bd 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -36,6 +36,7 @@
         pkgs.deepin.dde-daemon
         pkgs.deepin.dde-session-ui
         pkgs.deepin.deepin-image-viewer
+        pkgs.deepin.deepin-screenshot
       ];
 
       services.dbus.packages = [
@@ -44,6 +45,7 @@
         pkgs.deepin.dde-daemon
         pkgs.deepin.dde-session-ui
         pkgs.deepin.deepin-image-viewer
+        pkgs.deepin.deepin-screenshot
       ];
 
       systemd.packages = [
