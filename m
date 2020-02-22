From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub4dos: 0.4.6a-2019-05-12 -> 2020-01-28-8bb5845
Date: Sat, 22 Feb 2020 10:50:59 +0000
Message-ID: <80785.patch.98d0a4a0bfd7@nixpkgs.nixlore.dev>
In-Reply-To: <80785@nixpkgs.nixlore.dev>
References: <80785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80785/commits/98d0a4a0bfd76d3566b947096f2b1c84eb784d28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub4dos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/grub4dos/default.nix b/pkgs/tools/misc/grub4dos/default.nix
index 2dd8688232f8..ebe8f1efe142 100644
--- a/pkgs/tools/misc/grub4dos/default.nix
+++ b/pkgs/tools/misc/grub4dos/default.nix
@@ -6,7 +6,7 @@ let arch =
   else throw "Unknown architecture";
 in stdenv.mkDerivation {
   pname = "grub4dos";
-  version = "0.4.6a-2019-05-12";
+  version = "2020-01-28-8bb5845";
 
   src = fetchFromGitHub {
     owner = "chenall";
@@ -34,7 +34,7 @@ in stdenv.mkDerivation {
   enableParallelBuilding = false;
 
   meta = with stdenv.lib; {
-    homepage = http://grub4dos.chenall.net/;
+    homepage = "http://grub4dos.chenall.net/";
     description = "GRUB for DOS is the dos extension of GRUB";
     maintainers = with maintainers; [ abbradar ];
     platforms = platforms.linux;
