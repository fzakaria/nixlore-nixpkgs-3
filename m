From: "Brandon Dimcheff" <bdimchef-git@wieldim.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atom: 1.9.9 -> 1.10.1
Date: Wed, 07 Sep 2016 13:22:04 +0000
Message-ID: <18395.patch.b8022cad3cb7@nixpkgs.nixlore.dev>
In-Reply-To: <18395@nixpkgs.nixlore.dev>
References: <18395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18395/commits/b8022cad3cb75aa55e45a111d5e53ce82be43818
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index e76d1028ebf3..6cbd3dea825f 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "atom-${version}";
-  version = "1.9.9";
+  version = "1.10.1";
 
   src = fetchurl {
     url = "https://github.com/atom/atom/releases/download/v${version}/atom-amd64.deb";
-    sha256 = "1rgqajqc1z1n8ckwkxg61j0k6ridps25am54qdwjm25w53bd0z1x";
+    sha256 = "0v03a93qa57ajji4sfz7hyr06n20jnlq87103nr7wqycv1v4dm85";
     name = "${name}.deb";
   };
 
