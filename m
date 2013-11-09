From: "David Virgilio" <drvirgilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add period
Date: Sat, 09 Nov 2013 01:49:20 +0000
Message-ID: <1193.patch.f0e68cee47bb@nixpkgs.nixlore.dev>
In-Reply-To: <1193@nixpkgs.nixlore.dev>
References: <1193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1193/commits/f0e68cee47bbf9a78f07578a842efce9e0aef8b9
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/herbstluftwm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
index b1eac9c47210..5808782d8cad 100644
--- a/nixos/modules/services/x11/window-managers/herbstluftwm.nix
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -11,7 +11,7 @@ in
     services.xserver.windowManager.herbstluftwm.enable = mkOption {
       default = false;
       example = true;
-      description = "Enable the herbstluftwm window manager";
+      description = "Enable the herbstluftwm window manager.";
     };
   };
 
