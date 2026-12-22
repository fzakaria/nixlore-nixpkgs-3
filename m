From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2010: 0-unstable-2026-11-17 -> 0-unstable-2026-12-13
Date: Tue, 22 Dec 2026 06:44:34 +0000
Message-ID: <605874.patch.3cc337824643@nixpkgs.nixlore.dev>
In-Reply-To: <605874@nixpkgs.nixlore.dev>
References: <605874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605874/commits/3cc3378246437d945fe93e02e9a38dfe46eaeffb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
index 2c2f04386ad7..b97d88ffad15 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "snes9x2010";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2010";
-    rev = "82904a95e9bab2c3e63395e4b9ece8fdca8b785d";
-    hash = "sha256-UqN5uH22kvhPVByacyBxm00n7m+sc0VZHcHDWT5gRuU=";
+    rev = "7ed573616f6d2048634d9408d73b201fe51c0cb7";
+    hash = "sha256-te0nCyxhaMadlJ/rAca+u2l6EzbNTgmlMU+otta9UeU=";
   };
 
   makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 src.rev}" ];
