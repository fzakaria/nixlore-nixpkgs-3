From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gambatte: 0-unstable-2026-12-15 -> 0-unstable-2026-12-25
Date: Sun, 27 Dec 2026 03:06:39 +0000
Message-ID: <607873.patch.0bb00f13ef5d@nixpkgs.nixlore.dev>
In-Reply-To: <607873@nixpkgs.nixlore.dev>
References: <607873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607873/commits/0bb00f13ef5d0f2c8d29814fbf9e70da18b334ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gambatte.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
index 46cfd20b3d7e..a0794f07fc2b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gambatte.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gambatte";
-  version = "0-unstable-2026-12-15";
+  version = "0-unstable-2026-12-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gambatte-libretro";
-    rev = "c29be25df4e65241cb91830f138e2ef93a4cbdbd";
-    hash = "sha256-Q6Gaj9KsAs2CKGozUOyvAx3JraN59lyEVnbmQzbBo3Q=";
+    rev = "5ab5012179b54dd2f8c142f324d3e714c98cecac";
+    hash = "sha256-vI9K6ZSNl3eQsRVW4wR0R3DcIO29TI4FpNrFPf9zYec=";
   };
 
   meta = {
