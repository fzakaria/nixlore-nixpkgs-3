From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] nixos/kde5: install dolphin-plugins
Date: Wed, 21 Oct 2015 14:31:49 +0000
Message-ID: <10514.patch.bb915134ae7f@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/bb915134ae7f7bf84a19fe77e9a65735acfe91a7
X-GitHub-Login: aborsu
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
