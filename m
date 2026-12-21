From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] libretro.gw: 0-unstable-2026-04-20 -> 0-unstable-2026-12-15
Date: Mon, 21 Dec 2026 21:35:02 +0000
Message-ID: <605724.patch.3ee757710439@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/3ee757710439afa075d522b0797d74369fc8a967
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gw.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gw.nix b/pkgs/by-name/li/libretroPackages/cores/gw.nix
index 524a033db0fa..006115439deb 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gw.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gw.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gw";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gw-libretro";
-    rev = "91d599b951e7bfe7e040347f58667cba20074adc";
-    hash = "sha256-YRG16qhTHBpWynPJhrF1RS0ENEOP6kvq1TRdy+GJ478=";
+    rev = "864cffd1a73acfecc79c9e9daec9f45d71b44efd";
+    hash = "sha256-TmY792OalSNaqkqU7SgYSUswa9s0OzZfF+CDPITzVoQ=";
   };
 
   makefile = "Makefile";
