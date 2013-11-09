From: "David Virgilio" <drvirgilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add whitespace
Date: Sat, 09 Nov 2013 01:49:21 +0000
Message-ID: <1193.patch.1bc13a5812ae@nixpkgs.nixlore.dev>
In-Reply-To: <1193@nixpkgs.nixlore.dev>
References: <1193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1193/commits/1bc13a5812aee97a0db85346ed919d9a3210a624
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/herbstluftwm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
index 5808782d8cad..75c332d8bac7 100644
--- a/nixos/modules/services/x11/window-managers/herbstluftwm.nix
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -22,7 +22,7 @@ in
         ${pkgs.herbstluftwm}/bin/herbstluftwm
       ";
     };
-    environment.systemPackages = [pkgs.herbstluftwm];
+    environment.systemPackages = [ pkgs.herbstluftwm ];
   };
 }
 
