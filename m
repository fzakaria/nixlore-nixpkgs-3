From: =?utf-8?b?QWRvbGZvIEUuIEdhcmPDrWEgQ2FzdHJv?= <adolfo.garcia.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libqrencode: add maintainer
Date: Mon, 11 Jul 2016 11:33:25 +0000
Message-ID: <16861.patch.7ed5af7ee636@nixpkgs.nixlore.dev>
In-Reply-To: <16861@nixpkgs.nixlore.dev>
References: <16861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16861/commits/7ed5af7ee6364f5c0598f5c3fe254a53e30f1cfb
X-GitHub-Login: adolfogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                | 1 +
 pkgs/development/libraries/libqrencode/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index ca4dd4f98e8a..44a68975bd0e 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -15,6 +15,7 @@
   adev = "Adrien Devresse <adev@adev.name>";
   Adjective-Object = "Maxwell Huang-Hobbs <mhuan13@gmail.com>";
   adnelson = "Allen Nelson <ithinkican@gmail.com>";
+  adolfogc = "Adolfo E. García Castro <adolfo.garcia.cr@gmail.com>";
   aespinosa = "Allan Espinosa <allan.espinosa@outlook.com>";
   aflatter = "Alexander Flatter <flatter@fastmail.fm>";
   aforemny = "Alexander Foremny <alexanderforemny@googlemail.com>";
diff --git a/pkgs/development/libraries/libqrencode/default.nix b/pkgs/development/libraries/libqrencode/default.nix
index bf592743e593..1d0463c090a6 100644
--- a/pkgs/development/libraries/libqrencode/default.nix
+++ b/pkgs/development/libraries/libqrencode/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     '';
 
     license = licenses.gpl2Plus;
+    maintainers = [ maintainers.adolfogc ];
     platforms = platforms.unix;
   };
 }
