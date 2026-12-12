From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] fzssh: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:46 +0000
Message-ID: <601400.patch.a78b11e5729e@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/a78b11e5729eccb5de0346d348c2ab8ece44bd9e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151946.38XVP7ieZcoPrWELl-XpBIvgGfhHBfK5U0bJDAA-eyY@z>

---
 pkgs/by-name/fz/fzssh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fz/fzssh/package.nix b/pkgs/by-name/fz/fzssh/package.nix
index fa0b1ac2cc6a..57fe499c49fe 100644
--- a/pkgs/by-name/fz/fzssh/package.nix
+++ b/pkgs/by-name/fz/fzssh/package.nix
@@ -5,7 +5,7 @@
   libargon2,
   libfilezilla,
   meson,
-  nettle,
+  nettle_4,
   ninja,
   pkg-config,
   stdenv,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libargon2
     libfilezilla
-    nettle
+    nettle_4
   ];
 
   doCheck = true;
