From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-base: remove unused libgcrypt
Date: Thu, 17 Dec 2026 17:11:54 +0000
Message-ID: <603843.patch.9c06eea49a52@nixpkgs.nixlore.dev>
In-Reply-To: <603843@nixpkgs.nixlore.dev>
References: <603843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603843/commits/9c06eea49a5237cc08baddbc7a9a76b62b257375
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-base/package.nix b/pkgs/by-name/gn/gnustep-base/package.nix
index 90d2c5445b1d..d8dcfc83ff9f 100644
--- a/pkgs/by-name/gn/gnustep-base/package.nix
+++ b/pkgs/by-name/gn/gnustep-base/package.nix
@@ -15,7 +15,6 @@
   gnutls,
   icu,
   libffi,
-  libgcrypt,
   libiberty,
   libiconv,
   libjpeg,
@@ -63,7 +62,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     gnutls
     icu
     libffi
-    libgcrypt
     libiberty
     libiconv
     libjpeg
