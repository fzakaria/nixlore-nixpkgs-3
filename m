From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-wswan: 0-unstable-2026-07-31 -> 0-unstable-2026-12-25
Date: Sat, 26 Dec 2026 02:31:46 +0000
Message-ID: <607474.patch.9c1395d3d92f@nixpkgs.nixlore.dev>
In-Reply-To: <607474@nixpkgs.nixlore.dev>
References: <607474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607474/commits/9c1395d3d92f264addbf4888b39f429a5ab77c88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-wswan.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-wswan.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-wswan.nix
index cfa474f64b76..37b093ec9ba2 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-wswan.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-wswan.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-wswan";
-  version = "0-unstable-2026-07-31";
+  version = "0-unstable-2026-12-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-wswan-libretro";
-    rev = "4b01295838ea89e3f1355bbe4cb5cf98aa6108cd";
-    hash = "sha256-vCkh6duAEK/Am5oy1SYybE75gcc3idpd3Uvjt09a9uA=";
+    rev = "77d26500ac23f7d30ecfd4014a9ce2bdcbe67963";
+    hash = "sha256-Ck0pziGWHXTLNFipxHc3mb5bZTo0vO2xu28W4DF+5f0=";
   };
 
   makefile = "Makefile";
