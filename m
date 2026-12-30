From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnunet: drop unused libgnurl
Date: Wed, 30 Dec 2026 18:04:09 +0000
Message-ID: <609516.patch.c8e249d7acc0@nixpkgs.nixlore.dev>
In-Reply-To: <609516@nixpkgs.nixlore.dev>
References: <609516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609516/commits/c8e249d7acc071593d51569878634d3c62c23567
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/gn/gnunet/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnunet/package.nix b/pkgs/by-name/gn/gnunet/package.nix
index e7242dc08443..69effa9a3c7c 100644
--- a/pkgs/by-name/gn/gnunet/package.nix
+++ b/pkgs/by-name/gn/gnunet/package.nix
@@ -20,7 +20,6 @@
   jansson,
   libextractor,
   libgcrypt,
-  libgnurl,
   libidn,
   libmicrohttpd,
   libogg,
@@ -65,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     jansson
     libextractor
     libgcrypt
-    libgnurl
     libidn
     libmicrohttpd
     libogg
