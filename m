From: "Christopher Williamson" <christopher@previ.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Fixed package name - no idea what I was thinking here!
Date: Sun, 28 Apr 2019 16:50:28 +0000
Message-ID: <60380.patch.d564150ef00a@nixpkgs.nixlore.dev>
In-Reply-To: <60380@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380/commits/d564150ef00aa033da271c4e343ef8477cb6d9b7
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/rambox/pro.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
index 711ed508fef2..bdbedc5251e2 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/pro.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
@@ -1,7 +1,7 @@
 { autoPatchelfHook, electron, fetchurl, makeDesktopItem, makeWrapper, nodePackages, nss, stdenv, xdg_utils, xorg }:
 
 stdenv.mkDerivation rec {
-  pname = "rambox";
+  pname = "rambox-pro";
   version = "1.1.2";
 
   dontBuild = true;
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Messaging and emailing app that combines common web applications into one";
-    homepage = http://rambox.pro;
+    homepage = https://rambox.pro;
     license = licenses.unfree;
     maintainers = with maintainers; [ chrisaw ];
     platforms = [ "i686-linux" "x86_64-linux" ];
