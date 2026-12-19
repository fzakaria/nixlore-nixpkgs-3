From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlvncc: remove unused libgcrypt and gnutls
Date: Sat, 19 Dec 2026 15:38:57 +0000
Message-ID: <604709.patch.10f37a1405d9@nixpkgs.nixlore.dev>
In-Reply-To: <604709@nixpkgs.nixlore.dev>
References: <604709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604709/commits/10f37a1405d9be220deb8b45167799b56f21793a
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlvncc/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
index 97f33a6c6576..954e82dc02d2 100644
--- a/pkgs/by-name/wl/wlvncc/package.nix
+++ b/pkgs/by-name/wl/wlvncc/package.nix
@@ -5,10 +5,8 @@
   aml,
   cyrus_sasl,
   ffmpeg,
-  gnutls,
   libGL,
   libdrm,
-  libgcrypt,
   libjpeg,
   libpng,
   libxkbcommon,
@@ -47,10 +45,8 @@ stdenv.mkDerivation {
     aml
     cyrus_sasl
     ffmpeg
-    gnutls
     libGL
     libdrm
-    libgcrypt
     libjpeg
     libpng
     libxkbcommon
