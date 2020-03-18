From: "MrKorner" <62303226+MrKorner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Wed, 18 Mar 2020 00:12:10 +0000
Message-ID: <82818.patch.ab310b6eee45@nixpkgs.nixlore.dev>
In-Reply-To: <82818@nixpkgs.nixlore.dev>
References: <82818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82818/commits/ab310b6eee4566dcabe431e04426fd02e521c70c
X-GitHub-Login: MrKorner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xfce/panel-plugins/xfce4-netload-plugin/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix
index 90670478de4e..19f87e43cb0f 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-netload-plugin/default.nix
@@ -10,6 +10,6 @@ mkXfceDerivation rec {
   buildInputs = [ gtk3 libxfce4ui libxfce4util xfce4-panel xfconf ];
 
   meta = {
-    description = "Internet load speed plugin for Xfce panel";
+    description = "Internet load speed plugin for Xfce4 panel";
   };
 }
