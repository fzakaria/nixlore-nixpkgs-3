From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmplay-libvgm: 0.52.0-unstable-2026-10-07 -> 0.52.1-unstable-2026-12-21
Date: Mon, 28 Dec 2026 03:15:29 +0000
Message-ID: <608324.patch.4a61d984c679@nixpkgs.nixlore.dev>
In-Reply-To: <608324@nixpkgs.nixlore.dev>
References: <608324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608324/commits/4a61d984c679d485c9fce8feb8bbfcab7dd3b4b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmplay-libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmplay-libvgm/package.nix b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
index 03175143a56b..27e4c109d4b5 100644
--- a/pkgs/by-name/vg/vgmplay-libvgm/package.nix
+++ b/pkgs/by-name/vg/vgmplay-libvgm/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmplay-libvgm";
-  version = "0.52.0-unstable-2026-10-07";
+  version = "0.52.1-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "vgmplay-libvgm";
-    rev = "cad006c8606165e13411713c06b6846a00f6c4de";
-    hash = "sha256-lKKjNSfQjs+UOLzAn2BioXaa4vjkJWCH8w+CEO1sdhU=";
+    rev = "1ccafdfb9cc41735ef65dab764bf6451a8e07c4f";
+    hash = "sha256-e2gCF4XZaL6Ge8hxoctttwt05zYv7eS4R/amH4/IGLk=";
   };
 
   # We don't want text files in bindir
