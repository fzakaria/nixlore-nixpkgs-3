From: "Andreas Wiese" <aw-nixos@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nextcloud: 16.0.2 -> 16.0.3
Date: Mon, 15 Jul 2019 21:34:03 +0000
Message-ID: <64841.patch.2a54c2714433@nixpkgs.nixlore.dev>
In-Reply-To: <64841@nixpkgs.nixlore.dev>
References: <64841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64841/commits/2a54c2714433cf6c0d65c7c16dbb5ab7f10c9c48
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9dc6e984b5952e00317628f7469a66a0c3ec54c6)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 77d09e7da92c..8ed75d0a8d2e 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "nextcloud-${version}";
-  version = "16.0.2";
+  version = "16.0.3";
 
   src = fetchurl {
     url = "https://download.nextcloud.com/server/releases/${name}.tar.bz2";
-    sha256 = "0h9n8sbls68jn1bv89yg7rsri1ks0dvjhx0gk592a6qwjvbbd7gn";
+    sha256 = "1ww1517i05gaf71szx0qpdc87aczllcb39cvc8c26dm18z76hgx1";
   };
 
   installPhase = ''
