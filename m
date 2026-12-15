From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gambatte: 0-unstable-2026-11-27 -> 0-unstable-2026-12-15
Date: Tue, 15 Dec 2026 03:52:10 +0000
Message-ID: <602627.patch.71d87067d149@nixpkgs.nixlore.dev>
In-Reply-To: <602627@nixpkgs.nixlore.dev>
References: <602627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602627/commits/71d87067d1493eb9f828866f7b7e90590bbd9084
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215035210.GlmldSXQwSIKu59neziyJhxTEClICGlvx1vsoqsc2ko@z>

---
 pkgs/by-name/li/libretroPackages/cores/gambatte.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
index 00290fdfbc86..46cfd20b3d7e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gambatte";
-  version = "0-unstable-2026-11-27";
+  version = "0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gambatte-libretro";
-    rev = "b14881d382d251c75dcf465ccc9e0f1e1bb39ca9";
-    hash = "sha256-Yv6mnNRooUbvj48AoOEA5hHkossgWiDLhbQKCko28AY=";
+    rev = "c29be25df4e65241cb91830f138e2ef93a4cbdbd";
+    hash = "sha256-Q6Gaj9KsAs2CKGozUOyvAx3JraN59lyEVnbmQzbBo3Q=";
   };
 
   meta = {
