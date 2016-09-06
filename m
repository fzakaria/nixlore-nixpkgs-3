From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sane-frontends: update source url
Date: Tue, 06 Sep 2016 00:32:45 +0000
Message-ID: <18343.patch.1dca12c21d24@nixpkgs.nixlore.dev>
In-Reply-To: <18343@nixpkgs.nixlore.dev>
References: <18343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18343/commits/1dca12c21d24ee33197143ada659c213dc228c0a
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sane/frontends.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/sane/frontends.nix b/pkgs/applications/graphics/sane/frontends.nix
index 7e9e6fc0099b..3532a9439283 100644
--- a/pkgs/applications/graphics/sane/frontends.nix
+++ b/pkgs/applications/graphics/sane/frontends.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   name = "sane-frontends-1.0.14";
 
   src = fetchurl {
-    url = "ftp://ftp.sane-project.org/pub/sane/sane-frontends-1.0.14/${name}.tar.gz";
+    url = "https://alioth.debian.org/frs/download.php/file/1140/${name}.tar.gz";
     md5 = "c63bf7b0bb5f530cf3c08715db721cd3";
   };
 
