From: "MrKorner" <62303226+MrKorner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update default.nix
Date: Wed, 18 Mar 2020 00:12:09 +0000
Message-ID: <82818.patch.c33df1153604@nixpkgs.nixlore.dev>
In-Reply-To: <82818@nixpkgs.nixlore.dev>
References: <82818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82818/commits/c33df1153604578372303a70e988f9f90643c592
X-GitHub-Login: MrKorner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xfce/panel-plugins/xfce4-netload-plugin/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix
index d774649b5369..90670478de4e 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix
@@ -10,6 +10,6 @@ mkXfceDerivation rec {
   buildInputs = [ gtk3 libxfce4ui libxfce4util xfce4-panel xfconf ];
 
   meta = {
-    description = "Battery plugin for Xfce panel";
+    description = "Internet load speed plugin for Xfce panel";
   };
 }
