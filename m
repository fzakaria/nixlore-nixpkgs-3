From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt: Add xscreensaver to systemPackages
Date: Sun, 09 Oct 2016 02:58:23 +0000
Message-ID: <19377.patch.19779be53685@nixpkgs.nixlore.dev>
In-Reply-To: <19377@nixpkgs.nixlore.dev>
References: <19377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19377/commits/19779be53685a239c4bf401e4dbb6ce9175f983b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/lxqt.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index ed05882f4c02..d69f3cba8ccd 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -66,6 +66,7 @@ in
       pkgs.menu-cache
       pkgs.openbox # default window manager
       pkgs.qt5.qtsvg # provides QT5 plugins for svg icons
+      pkgs.xscreensaver
     ];
 
     # Link some extra directories in /run/current-system/software/share
