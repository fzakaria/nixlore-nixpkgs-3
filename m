From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-12-08 -> 0-unstable-2026-12-19
Date: Sat, 19 Dec 2026 19:59:29 +0000
Message-ID: <604778.patch.48872b5ae48a@nixpkgs.nixlore.dev>
In-Reply-To: <604778@nixpkgs.nixlore.dev>
References: <604778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604778/commits/48872b5ae48a992de51e5c2931fea78179af92b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 4dd0785a055e..720dd33d318b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-12-08";
+  version = "0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "e56fc97f2cfa285186e8e5bf8c3a1c849f43a026";
-    hash = "sha256-7H07/gd+EAyZZcrIjLeRXBLSk/T/1Owttz/z6Cuym9o=";
+    rev = "64e84f89105bc86486ad4cab4039222b254e776d";
+    hash = "sha256-CgWC+rcOLcgqJ1ru0PkYoawyf+8/sJfmTEqSrRAWbSE=";
   };
 
   makefile = "Makefile";
