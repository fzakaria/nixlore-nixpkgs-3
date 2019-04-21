From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos/deepin: add dde-session-ui dbus service
Date: Sun, 21 Apr 2019 00:56:56 +0000
Message-ID: <59943.patch.f239997fde9a@nixpkgs.nixlore.dev>
In-Reply-To: <59943@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943/commits/f239997fde9abb01eec5e89feba5acdc32198f3b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index ca0bdf0fdffa..74dae901f68b 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -34,12 +34,14 @@
         pkgs.deepin.dde-api
         pkgs.deepin.dde-calendar
         pkgs.deepin.dde-daemon
+        pkgs.deepin.dde-session-ui
       ];
 
       services.dbus.packages = [
         pkgs.deepin.dde-api
         pkgs.deepin.dde-calendar
         pkgs.deepin.dde-daemon
+        pkgs.deepin.dde-session-ui
       ];
 
       systemd.packages = [
