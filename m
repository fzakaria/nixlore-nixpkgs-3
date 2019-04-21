From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/deepin: add dde-dock dbus service
Date: Sun, 21 Apr 2019 00:57:00 +0000
Message-ID: <59943.patch.8ed9f9fedfb8@nixpkgs.nixlore.dev>
In-Reply-To: <59943@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943/commits/8ed9f9fedfb81a40b09ccbc23be16726c8ea9253
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index 757062507845..988b9b91cfd4 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -34,6 +34,7 @@
         pkgs.deepin.dde-api
         pkgs.deepin.dde-calendar
         pkgs.deepin.dde-daemon
+        pkgs.deepin.dde-dock
         pkgs.deepin.dde-session-ui
         pkgs.deepin.deepin-image-viewer
         pkgs.deepin.deepin-screenshot
@@ -43,6 +44,7 @@
         pkgs.deepin.dde-api
         pkgs.deepin.dde-calendar
         pkgs.deepin.dde-daemon
+        pkgs.deepin.dde-dock
         pkgs.deepin.dde-session-ui
         pkgs.deepin.deepin-image-viewer
         pkgs.deepin.deepin-screenshot
