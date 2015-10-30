From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] nixos/kde5: install oxygen-icons
Date: Fri, 30 Oct 2015 21:47:29 +0000
Message-ID: <10731.patch.88b99f0054ef@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/88b99f0054efdf1257551ba208555e041cc8c6e0
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/kde5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
index bde5aad07a05..4f72d0f47cd9 100644
--- a/nixos/modules/services/x11/desktop-managers/kde5.nix
+++ b/nixos/modules/services/x11/desktop-managers/kde5.nix
@@ -99,6 +99,7 @@ in
         kdeApps.dolphin
         kdeApps.konsole
 
+        kdeApps.oxygen-icons
         pkgs.hicolor_icon_theme
 
         plasma5.kde-gtk-config
