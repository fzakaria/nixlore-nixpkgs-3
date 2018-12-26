From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qogir-theme: fix pname
Date: Wed, 26 Dec 2018 10:02:52 +0000
Message-ID: <52918.patch.3718e3782093@nixpkgs.nixlore.dev>
In-Reply-To: <52918@nixpkgs.nixlore.dev>
References: <52918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52918/commits/3718e378209311edfd15967b7531feb69db606fb
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: romildo <malaquias@gmail.com>
---
 pkgs/data/themes/qogir/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/qogir/default.nix b/pkgs/data/themes/qogir/default.nix
index c3126b80ba12..ee1808cd68e4 100644
--- a/pkgs/data/themes/qogir/default.nix
+++ b/pkgs/data/themes/qogir/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, gdk_pixbuf, librsvg, gtk-engine-murrine }:
 
 stdenv.mkDerivation rec {
-  pname = "qogir";
+  pname = "qogir-theme";
   version = "2018-11-12";
 
   src = fetchFromGitHub {
