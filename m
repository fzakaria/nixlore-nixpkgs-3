From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-talk-desktop: 2.3.6 -> 2.3.7
Date: Thu, 24 Dec 2026 07:07:11 +0000
Message-ID: <606802.patch.9d7f71d28b54@nixpkgs.nixlore.dev>
In-Reply-To: <606802@nixpkgs.nixlore.dev>
References: <606802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606802/commits/9d7f71d28b54d2d4796624a8add675182f9cba76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 5eb74aed153f..9371ad4a9542 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -33,11 +33,11 @@
 }:
 let
   pname = "nextcloud-talk-desktop";
-  version = "2.3.6"; # Ensure both hashes (Linux and Darwin) are updated!
+  version = "2.3.7"; # Ensure both hashes (Linux and Darwin) are updated!
 
   hashes = {
-    linux = "sha256-pYjh1Vwi80Ob6PtyYOk/JSdIMn3yW6MWohEYz/HeGO8=";
-    darwin = "sha256-vF6VdHyOGz3yz11Th+z6UgGRtzg1ZegI6aVx5Gv/AK8=";
+    linux = "sha256-HXUK0N+Ps5P/A2RvJXTWvDwUInDA/ajWVeL/jYTKv0Y=";
+    darwin = "sha256-b5Sld8Xd6LkVZtyLpotsxk8RtpgBDi4MOuFbFbi80Vs=";
   };
 
   # Only x86_64-linux is supported with Darwin support being universal
