From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspberrypi-eeprom: 2026.10.30-2712 -> 2026.12.02.1-2712
Date: Wed, 23 Dec 2026 05:14:45 +0000
Message-ID: <606280.patch.1e2239f8d394@nixpkgs.nixlore.dev>
In-Reply-To: <606280@nixpkgs.nixlore.dev>
References: <606280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606280/commits/1e2239f8d3946698326e5748425311eed69575e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspberrypi-eeprom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
index a170e9bbedbf..9b60e5de6ffe 100644
--- a/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
+++ b/pkgs/by-name/ra/raspberrypi-eeprom/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raspberrypi-eeprom";
-  version = "2026.10.30-2712";
+  version = "2026.12.02.1-2712";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "rpi-eeprom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZxOZRNi9zYQA/zbM1i8qphl3PkucDvwoMwHfgsBEwTk=";
+    hash = "sha256-zHBoQLM4feRH3l3xwNqsBT0j19Bdi5tE2z4BCLqDZ3s=";
   };
 
   buildInputs = [ python3 ];
