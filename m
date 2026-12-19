From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce4-mailwatch-plugin: remove unused libgcrypt
Date: Sat, 19 Dec 2026 15:42:27 +0000
Message-ID: <604710.patch.6d37a9c5f1bd@nixpkgs.nixlore.dev>
In-Reply-To: <604710@nixpkgs.nixlore.dev>
References: <604710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604710/commits/6d37a9c5f1bdc36776561c9d3a0ad8745566b6c4
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix b/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
index 9d7419d6df74..02f12f9c0597 100644
--- a/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
@@ -13,7 +13,6 @@
   glib,
   gtk3,
   gnutls,
-  libgcrypt,
   gitUpdater,
 }:
 
@@ -43,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     gnutls
-    libgcrypt
   ];
 
   passthru.updateScript = gitUpdater {
