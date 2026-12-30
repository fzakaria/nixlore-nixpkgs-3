From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] taler-challenger: drop unused libgnurl
Date: Wed, 30 Dec 2026 18:04:10 +0000
Message-ID: <609516.patch.0556586b58f6@nixpkgs.nixlore.dev>
In-Reply-To: <609516@nixpkgs.nixlore.dev>
References: <609516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609516/commits/0556586b58f6742f7efd2862ccd8d67fe38bd83d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ta/taler-challenger/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ta/taler-challenger/package.nix b/pkgs/by-name/ta/taler-challenger/package.nix
index e81718ef4fb6..a49465189fa4 100644
--- a/pkgs/by-name/ta/taler-challenger/package.nix
+++ b/pkgs/by-name/ta/taler-challenger/package.nix
@@ -9,7 +9,6 @@
   curl,
   gnunet,
   jansson,
-  libgnurl,
   libmicrohttpd,
   libsodium,
   libtool,
@@ -57,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     gnunet
     jansson
     libgcrypt
-    libgnurl
     libmicrohttpd
     libpq
     libsodium
