From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] nixos/deepin: add deepin-image-viewer dbus service
Date: Sun, 21 Apr 2019 00:56:57 +0000
Message-ID: <59943.patch.65c6aff2170d@nixpkgs.nixlore.dev>
In-Reply-To: <59943@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943/commits/65c6aff2170d38ef16e08ab8ddd7e53426dda4cf
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index 74dae901f68b..f01b6e59e2d9 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -35,6 +35,7 @@
         pkgs.deepin.dde-calendar
         pkgs.deepin.dde-daemon
         pkgs.deepin.dde-session-ui
+        pkgs.deepin.deepin-image-viewer
       ];
 
       services.dbus.packages = [
@@ -42,6 +43,7 @@
         pkgs.deepin.dde-calendar
         pkgs.deepin.dde-daemon
         pkgs.deepin.dde-session-ui
+        pkgs.deepin.deepin-image-viewer
       ];
 
       systemd.packages = [
