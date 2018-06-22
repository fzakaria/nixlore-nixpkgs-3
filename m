From: "Victor Palma" <palma.victor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-awesome-5: update to version 5.1.0
Date: Fri, 22 Jun 2018 18:34:31 +0000
Message-ID: <42388.patch.d9659c158046@nixpkgs.nixlore.dev>
In-Reply-To: <42388@nixpkgs.nixlore.dev>
References: <42388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42388/commits/d9659c158046701a95176372a352b83018f527cd
X-GitHub-Login: devx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/font-awesome-5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/font-awesome-5/default.nix b/pkgs/data/fonts/font-awesome-5/default.nix
index 6bb175f1ecac..77c2ed4d780c 100644
--- a/pkgs/data/fonts/font-awesome-5/default.nix
+++ b/pkgs/data/fonts/font-awesome-5/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchzip }:
 
 let
-  version = "5.0.6";
+  version = "5.1.0";
 in fetchzip rec {
   name = "font-awesome-${version}";
 
@@ -14,7 +14,7 @@ in fetchzip rec {
     unzip -j $downloadedFile "Font-Awesome-${version}/use-on-desktop/Font Awesome 5 Free-Solid-900.otf" -d $out/share/fonts/opentype
   '';
 
-  sha256 = "1p7xb8s371r62rx0akcnlkk4mspjid6y0s9h04gakx83ymgjlfg4";
+  sha256 = "12m35bk61d8pddhybg2jpl5xv16dclz1qacdmk05m11nzshd3nz1";
 
   meta = with stdenv.lib; {
     description = "Font Awesome - OTF font";
