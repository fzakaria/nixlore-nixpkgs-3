From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: remove unused libgnome-keyring
Date: Fri, 18 Dec 2026 09:21:59 +0000
Message-ID: <604121.patch.311969ae85af@nixpkgs.nixlore.dev>
In-Reply-To: <604121@nixpkgs.nixlore.dev>
References: <604121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604121/commits/311969ae85af7b1e7d15ff47bb1e7a86058d97ad
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lutris/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 135309012243..1602a03ebd4e 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -20,7 +20,6 @@ let
       zenity
       gtksourceview3
       gnome-desktop
-      libgnome-keyring
       webkitgtk_4_1
       adwaita-icon-theme
     ];
