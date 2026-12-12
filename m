From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] wslay: pin to nettle_3
Date: Sat, 12 Dec 2026 15:19:48 +0000
Message-ID: <601400.patch.e030f0e1debc@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e030f0e1debc5803e1239461590ad3aa83f15feb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151948.VtemcDfxTcF-ewgF7AxlBJ8WpV8WPGB312g1mWxdgVQ@z>

---
 pkgs/by-name/ws/wslay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ws/wslay/package.nix b/pkgs/by-name/ws/wslay/package.nix
index 229d1e335859..6d4a29c432c8 100644
--- a/pkgs/by-name/ws/wslay/package.nix
+++ b/pkgs/by-name/ws/wslay/package.nix
@@ -6,7 +6,7 @@
   cunit,
   sphinx,
   autoreconfHook,
-  nettle,
+  nettle_3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     sphinx
   ];
 
-  buildInputs = [ nettle ];
+  buildInputs = [ nettle_3 ];
 
   doCheck = true;
 
