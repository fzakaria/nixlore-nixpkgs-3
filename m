From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] libretro.play: 0-unstable-2026-12-04 -> 0-unstable-2026-12-17
Date: Mon, 28 Dec 2026 00:55:30 +0000
Message-ID: <608285.patch.01486a5fc8b7@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/01486a5fc8b7ea02201dfd7e57c1741859ac593c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/play.nix b/pkgs/by-name/li/libretroPackages/cores/play.nix
index f2fa1233e292..52a160a8bbde 100644
--- a/pkgs/by-name/li/libretroPackages/cores/play.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2026-12-04";
+  version = "0-unstable-2026-12-17";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "c15873b58aeaa6ae6dd0e2886b6d4804afa9c76d";
-    hash = "sha256-8Bi7Ae5sV4ZAVXdj4H0FtcVFeqGmuRySv/h7ur3ugT0=";
+    rev = "fcca0c4ad8dc6cbc4f182194a067247a9c564f7c";
+    hash = "sha256-f5QqTUobsI2/qJgkctbmyj6cnDgJZClgCikUBEcb67g=";
     fetchSubmodules = true;
   };
 
