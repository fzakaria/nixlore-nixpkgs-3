From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.arcmenu: 69.2 -> 70.0
Date: Sat, 02 Jan 2027 07:27:24 +0000
Message-ID: <610468.patch.9edf44847b22@nixpkgs.nixlore.dev>
In-Reply-To: <610468@nixpkgs.nixlore.dev>
References: <610468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610468/commits/9edf44847b222b36370290fe1f75a9f7a68aa3b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds GNOME 51 support.

Changelog: https://gitlab.com/arcmenu/ArcMenu/-/releases/v70.0

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit e322e702bddf87be50b8a581f4340df015d6845e)
---
 pkgs/desktops/gnome/extensions/arcmenu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/arcmenu/default.nix b/pkgs/desktops/gnome/extensions/arcmenu/default.nix
index 185eeabd0e1d..ef253f648a66 100644
--- a/pkgs/desktops/gnome/extensions/arcmenu/default.nix
+++ b/pkgs/desktops/gnome/extensions/arcmenu/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-arcmenu";
-  version = "69.2";
+  version = "70.0";
 
   src = fetchFromGitLab {
     owner = "arcmenu";
     repo = "ArcMenu";
     rev = "v${version}";
-    hash = "sha256-BdvFeoXwGxFlBH1JqcSDAKMzN+wBEmZdsz+gXWxQF6Y=";
+    hash = "sha256-ir+N1SaR8g+b4CUW0VcTE3PLd7aUGz2coCDqgtZVT/A=";
   };
 
   patches = [
