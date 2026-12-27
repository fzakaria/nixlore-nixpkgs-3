From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.unite: 85 -> 86
Date: Sun, 27 Dec 2026 14:31:43 +0000
Message-ID: <608074.patch.798cbeded690@nixpkgs.nixlore.dev>
In-Reply-To: <608074@nixpkgs.nixlore.dev>
References: <608074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608074/commits/798cbeded690edcc69ee4b5ef41087277d917447
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/unite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/unite/default.nix b/pkgs/desktops/gnome/extensions/unite/default.nix
index 95c6398d6cc1..54690831785c 100644
--- a/pkgs/desktops/gnome/extensions/unite/default.nix
+++ b/pkgs/desktops/gnome/extensions/unite/default.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gnome-shell-extension-unite";
-  version = "85";
+  version = "86";
 
   src = fetchFromGitHub {
     owner = "hardpixel";
     repo = "unite-shell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SN5DYyyZux3jeGgrOc/fd9QcjPRReb2rVZk987saXmQ=";
+    hash = "sha256-CTMqS0hBXLbzWFWjomFDXa8M0uH1TIbYivzce3rHjTM=";
   };
 
   passthru = {
