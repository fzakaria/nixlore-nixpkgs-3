From: "Simon Vandel Sillesen" <simon.vandel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Make description conform to nixos standards
Date: Sat, 24 Oct 2015 11:05:34 +0000
Message-ID: <10573.patch.c5e8cd961c8a@nixpkgs.nixlore.dev>
In-Reply-To: <10573@nixpkgs.nixlore.dev>
References: <10573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10573/commits/c5e8cd961c8a43f585fd9f50d055e762ab31b0bd
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/gtk3/paper-gtk-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/themes/gtk3/paper-gtk-theme/default.nix b/pkgs/misc/themes/gtk3/paper-gtk-theme/default.nix
index 637fd562bf18..c7cf3a871b58 100644
--- a/pkgs/misc/themes/gtk3/paper-gtk-theme/default.nix
+++ b/pkgs/misc/themes/gtk3/paper-gtk-theme/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   preferLocalBuild = true;
 
   meta = with stdenv.lib; {
-    description = "Paper is a modern desktop theme suite. Its design is mostly flat with a minimal use of shadows for depth.";
+    description = "A modern desktop theme suite featuring a mostly flat with a minimal use of shadows for depth";
     homepage = "http://snwh.org/paper/";
     license = licenses.gpl3;
     maintainers = [ maintainers.simonvandel ];
