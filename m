From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx-rearmed: 0-unstable-2026-12-07 -> 0-unstable-2026-12-14
Date: Sat, 19 Dec 2026 17:03:59 +0000
Message-ID: <604729.patch.a8f9722dafab@nixpkgs.nixlore.dev>
In-Reply-To: <604729@nixpkgs.nixlore.dev>
References: <604729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604729/commits/a8f9722dafabbce5974b296b0bb733deb8e44279
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
index 6755e8f63039..f92ec85a8370 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "pcsx-rearmed";
-  version = "0-unstable-2026-12-07";
+  version = "0-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "pcsx_rearmed";
-    rev = "739260736b4d6ab22921ffd2391762476199c434";
-    hash = "sha256-DpFhtBsfxxvp8DG5cWqiEeETJbiYOqXJ9ehP/FFj0Cg=";
+    rev = "e18c57469424764a191275868fa292da5899cb42";
+    hash = "sha256-GMoPgYl4lYszkqe3weNRgC+qwmz7PM3m0V6oVmpvDwI=";
   };
 
   dontConfigure = true;
