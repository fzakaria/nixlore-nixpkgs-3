From: "Daan Wynen" <black-puppydog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typo
Date: Fri, 10 Nov 2017 21:49:03 +0000
Message-ID: <31503.patch.131676ff159e@nixpkgs.nixlore.dev>
In-Reply-To: <31503@nixpkgs.nixlore.dev>
References: <31503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31503/commits/131676ff159eb8318ff512badad4cac812ca840d
X-GitHub-Login: black-puppydog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/avra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/avra/default.nix b/pkgs/development/compilers/avra/default.nix
index 706659194005..88a34bd6fd6e 100644
--- a/pkgs/development/compilers/avra/default.nix
+++ b/pkgs/development/compilers/avra/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "Assember for the Atmel AVR microcontroller family";
+    description = "Assembler for the Atmel AVR microcontroller family";
     homepage = http://avra.sourceforge.net/;
     license = licenses.gpl2Plus;
     platforms = platforms.all;
