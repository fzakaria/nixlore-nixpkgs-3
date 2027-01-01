From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl88x2bu: 0-unstable-2026-10-27 -> 0-unstable-2026-12-04
Date: Fri, 01 Jan 2027 22:42:22 +0000
Message-ID: <610337.patch.5ee08c2d8dd4@nixpkgs.nixlore.dev>
In-Reply-To: <610337@nixpkgs.nixlore.dev>
References: <610337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610337/commits/5ee08c2d8dd48666c42289420e68114724837753
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e540890da04ad57cd58faca077fc135bf42eb8ac)
---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index 97b3e12bb149..3e5e8b63fc3d 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "0-unstable-2026-10-27";
+  version = "0-unstable-2026-12-04";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "RinCat";
     repo = "RTL88x2BU-Linux-Driver";
-    rev = "465ae7cb522a382adc85ea5c31f228af8d172148";
-    hash = "sha256-+UDY9B6ZjwkDNbVoYhpwAiZ+cLd72/LMp/mQ6LJN5+0=";
+    rev = "dbbd779cd59bcb65c2dd8e88182de810d27be1fd";
+    hash = "sha256-J8dOZbwuoR0SEYr0MY7SZhOoqSwD5pFdfuAdoF91ihs=";
   };
 
   prePatch = ''
