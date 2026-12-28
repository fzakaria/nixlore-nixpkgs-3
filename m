From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.3.418 -> 4.3.462
Date: Mon, 28 Dec 2026 12:26:01 +0000
Message-ID: <608447.patch.75a4af53ef2a@nixpkgs.nixlore.dev>
In-Reply-To: <608447@nixpkgs.nixlore.dev>
References: <608447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608447/commits/75a4af53ef2a23e722a57b721eb3bf9b7c8706e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 20986844bac5..49dac50636fb 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -14,23 +14,23 @@
 }:
 let
   pname = "beeper";
-  version = "4.3.418";
+  version = "4.3.462";
 
   inherit (stdenv.hostPlatform) system;
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-x86_64.AppImage";
-      hash = "sha256-OCjaU7srw9n8MkPP5+Jmzg45DewrYYPlT2jE5cbJEjY=";
+      hash = "sha256-dBEilamrg6lW78VhPMUulDGl3RGsOtIp9/wmcyrh4S4=";
     };
     aarch64-linux = fetchurl {
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-arm64.AppImage";
-      hash = "sha256-RDHLKhe9XzObmejadI00qrcRSu1qrZt7qtiDo5MakHw=";
+      hash = "sha256-WMwj+lOzHe74MH3y5lbQtRSghObJPbnLC6wMCDmkxfo=";
     };
     aarch64-darwin = fetchurl {
       # Zip unpacks cleanly with unzip; the download API redirects to a .dmg.
       url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-arm64-mac.zip";
-      hash = "sha256-gXcSELrslw8iNbqg62VX6/BgdwJ3MbojDOn5JayFcuA=";
+      hash = "sha256-KIYIGxqAl3mC3czgBwngPkxIIg0Eq2MiTnCHaWPAn84=";
     };
   };
 
