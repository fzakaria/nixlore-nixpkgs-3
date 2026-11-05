From: "samhatter" <sammyvincent2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] plex-desktop: adding libxcursor
Date: Thu, 05 Nov 2026 21:32:02 +0000
Message-ID: <583792.patch.ac50c9cb5248@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/ac50c9cb52482ee000e033f3c8e4b9238ec1356c
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 3edbbf4a1c26..dcb0fbb3ba62 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -33,6 +33,7 @@
   libxinerama,
   libxdamage,
   libxcomposite,
+  libxcursor,
   xrandr,
   libxshmfence,
 }:
@@ -151,6 +152,7 @@ buildFHSEnv {
   targetPkgs = pkgs: [
     alsa-lib
     libdrm
+    libxcursor
     xkeyboard_config
   ];
 
