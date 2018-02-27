From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix maintainer name 'gavin' to match GitHub username
Date: Tue, 27 Feb 2018 03:58:17 +0000
Message-ID: <35744.patch.43f22d7d3f77@nixpkgs.nixlore.dev>
In-Reply-To: <35744@nixpkgs.nixlore.dev>
References: <35744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35744/commits/43f22d7d3f77d0e9c614950978e86e77fe66cefd
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                    | 2 +-
 pkgs/applications/networking/p2p/frostwire/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0cc8fe522a21..dbfb02fec5e0 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -257,7 +257,7 @@
   gal_bolle = "Florent Becker <florent.becker@ens-lyon.org>";
   garbas = "Rok Garbas <rok@garbas.si>";
   garrison = "Jim Garrison <jim@garrison.cc>";
-  gavin = "Gavin Rogers <gavin@praxeology.co.uk>";
+  gavinrogers = "Gavin Rogers <gavin@praxeology.co.uk>";
   gebner = "Gabriel Ebner <gebner@gebner.org>";
   geistesk = "Alvar Penning <post@0x21.biz>";
   genesis = "Ronan Bignaux <ronan@aimao.org>";
diff --git a/pkgs/applications/networking/p2p/frostwire/default.nix b/pkgs/applications/networking/p2p/frostwire/default.nix
index 8a159f033aec..ae03455ba3c1 100644
--- a/pkgs/applications/networking/p2p/frostwire/default.nix
+++ b/pkgs/applications/networking/p2p/frostwire/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     homepage = http://www.frostwire.com/;
     description = "BitTorrent Client and Cloud File Downloader";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ gavin ];
+    maintainers = with maintainers; [ gavinrogers ];
     platforms = platforms.all;
   };
 }
