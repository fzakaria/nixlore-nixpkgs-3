From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xboxdrv: 0.8.5 -> 0.8.8
Date: Thu, 18 Feb 2016 06:03:50 +0000
Message-ID: <13090.patch.4b6eafa884d2@nixpkgs.nixlore.dev>
In-Reply-To: <13090@nixpkgs.nixlore.dev>
References: <13090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13090/commits/4b6eafa884d22ab9fd17d7369de9419748b53e49
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/xboxdrv/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/drivers/xboxdrv/default.nix b/pkgs/misc/drivers/xboxdrv/default.nix
index a40dd0bd31dc..a6f99cca8ccd 100644
--- a/pkgs/misc/drivers/xboxdrv/default.nix
+++ b/pkgs/misc/drivers/xboxdrv/default.nix
@@ -2,13 +2,13 @@
 , libusb1, boost, glib, dbus_glib }:
 
 let
-  version = "0.8.5";
+  version = "0.8.8";
 in stdenv.mkDerivation {
   name = "xboxdrv-${version}";
 
   src = fetchurl {
-    url = "https://github.com/Grumbel/xboxdrv/archive/v${version}.tar.gz";
-    sha256 = "0xg2dhfsk3i693rgwr1pr532b3hk3zmjxlx55g6bplslr94bibi2";
+    url = "https://github.com/xboxdrv/xboxdrv/archive/v${version}.tar.gz";
+    sha256 = "0jx2wqmc7602dxyj19n3h8x0cpy929h7c0h39vcc5rf0q74fh3id";
   };
 
   patchPhase = ''
