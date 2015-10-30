From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] nixos/kde5: install dolphin-plugins
Date: Fri, 30 Oct 2015 21:47:54 +0000
Message-ID: <10731.patch.b4b2e7c23de3@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/b4b2e7c23de3d3c1085c167144f32f4a314fcb80
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/kde5.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
index 00859885e087..3b428cc612c1 100644
--- a/nixos/modules/services/x11/desktop-managers/kde5.nix
+++ b/nixos/modules/services/x11/desktop-managers/kde5.nix
@@ -98,6 +98,7 @@ in
         plasma5.plasma-workspace-wallpapers
 
         kdeApps.dolphin
+        kdeApps.dolphin-plugins
         kdeApps.konsole
 
         kdeApps.oxygen-icons
