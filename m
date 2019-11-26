From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/73] feat: add nm-applet
Date: Tue, 26 Nov 2019 03:10:53 +0000
Message-ID: <74242.patch.82b4e176914a@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/82b4e176914a756c5e3910fcc8f710928db2cfb0
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index f17c29ef3240..93e498dfdb57 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -28,7 +28,7 @@ in
       # session requirements
       cinnamon-screensaver
       # nemo-autostart: provided by nemo
-      # nm-applet: TODO
+      pkgs.gnome3.networkmanagerapplet
       # cinnamon-killer-daemon: provided by cinnamon-common
 
       # packages
