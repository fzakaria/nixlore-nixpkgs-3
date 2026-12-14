From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ch341eeprom: 0-unstable-2026-12-02 -> 0-unstable-2026-12-04
Date: Mon, 14 Dec 2026 04:27:17 +0000
Message-ID: <602180.patch.33235d487d68@nixpkgs.nixlore.dev>
In-Reply-To: <602180@nixpkgs.nixlore.dev>
References: <602180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602180/commits/33235d487d6898355be81c5092d2dfb15271828d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/ch341eeprom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/ch341eeprom/package.nix b/pkgs/by-name/ch/ch341eeprom/package.nix
index 8a8c966d7783..90aace3e0ebd 100644
--- a/pkgs/by-name/ch/ch341eeprom/package.nix
+++ b/pkgs/by-name/ch/ch341eeprom/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "ch341eeprom";
-  version = "0-unstable-2026-12-02";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "command-tab";
     repo = "ch341eeprom";
-    rev = "68246fc974fbcf37cf93d1709f4f150d107a00e2";
-    hash = "sha256-cNCclPDSyySJHgZqZBXS4Jo6g2x/9y/VjQUKeIm/Uag=";
+    rev = "d32916e1c5622c378d8985ef9a46426ca6119f13";
+    hash = "sha256-zaUXTGBgD83ufSHoyhot/pvBJty1C8x4c9uCyJI3izs=";
   };
 
   buildInputs = [ libusb1 ];
