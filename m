From: "Martin Knudsen" <martin.knudsen@otto.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-cli: 1.1.17123800 -> 1.1.17205650
Date: Fri, 18 Dec 2026 09:46:00 +0000
Message-ID: <604128.patch.54aeb24c4de7@nixpkgs.nixlore.dev>
In-Reply-To: <604128@nixpkgs.nixlore.dev>
References: <604128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604128/commits/54aeb24c4de76b6684fa7ad5123b1dd30384296f
X-GitHub-Login: mknudsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/an/android-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index a398a8af4d21..155ddf701ccf 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -9,19 +9,19 @@
 }:
 
 let
-  version = "1.1.17123800";
+  version = "1.1.17205650";
   platformData = {
     x86_64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_x86_64/android-cli";
-      hash = "sha256-E1Dk8YIBW4M/Xp6AynzejRT59geNEQ1E+++HshVWyT8=";
+      hash = "sha256-shL9FHIfTY6zhNpykBIwVGvGcneiEesfQe8y+WSJaYE=";
     };
     aarch64-linux = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/linux_arm64/android-cli";
-      hash = "sha256-quCFDc/fdTB7ynD2+U3/+3WuvaNEH8TRnfrrHsBrRtw=";
+      hash = "sha256-aJyPnqjqjZi9YoQK5eGCaKozK6ghmwFWUUgo0pOuGFo=";
     };
     aarch64-darwin = fetchurl {
       url = "https://dl.google.com/android/cli/${version}/darwin_arm64/android-cli";
-      hash = "sha256-sE4Mpa2cqavV7zNqnPZZmSrCNEHQ6v76Akegq9eKzoM=";
+      hash = "sha256-fg3ShLTw5h1xXYfjOQX3ermgSislZ88S8PVqmeSKqfY=";
     };
   };
 
