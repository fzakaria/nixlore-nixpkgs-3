From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlvncc: remove unused libgcrypt and gnutls
Date: Sat, 19 Dec 2026 21:44:41 +0000
Message-ID: <604814.patch.506096071def@nixpkgs.nixlore.dev>
In-Reply-To: <604814@nixpkgs.nixlore.dev>
References: <604814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604814/commits/506096071def5f2f1931e1da60c754e5a5e8b13b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10f37a1405d9be220deb8b45167799b56f21793a)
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
