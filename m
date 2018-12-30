From: "hoijui" <hoijui.quaero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update xfce4-timer-plugin.nix
Date: Sun, 30 Dec 2018 12:31:03 +0000
Message-ID: <53076.patch.4a59a5f984ac@nixpkgs.nixlore.dev>
In-Reply-To: <53076@nixpkgs.nixlore.dev>
References: <53076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53076/commits/4a59a5f984ac4f8f12149949ce66da8327e7eee2
X-GitHub-Login: hoijui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to have been copy pasted fro man other plugin and not adjusted
---
 pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix
index c420c9fb6436..fcc834202d95 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin.nix
@@ -22,7 +22,8 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "http://goodies.xfce.org/projects/panel-plugins/${p_name}";
-    description = "Battery plugin for Xfce panel";
+    description = "A simple XFCE panel plugin that lets the user run an alarm at a specified time or at the end of a specified countdown period";
+    longDescription = "The plugin is quite simple – it displays a progressbar showing the percentage of the time elapsed. Left-clicking on the plugin area opens a menu of available alarms. After selecting one, the user can start or stop the timer by selecting “start/stop timer” entry in the same menu. New alarms are added through the preferences window. Each alarm is either a countdown or is run at a specified time. By default a simple dialog pops up at the end of the countdown. The user can choose an external command to be run as the alarm and may also choose to have this repeated a specified number of times with a given interval between repetitions.";
     platforms = platforms.linux;
     license = licenses.gpl2;
     maintainers = [ ];
