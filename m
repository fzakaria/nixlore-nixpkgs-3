From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
Date: Sun, 28 Apr 2019 16:50:26 +0000
Message-ID: <60380.patch.794956fa6abc@nixpkgs.nixlore.dev>
In-Reply-To: <60380@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380/commits/794956fa6abcfcff3720dfb3fda5568d9ca0c1bc
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: cawilliamson <home@chrisaw.com>
---
 .../networking/instant-messengers/rambox-pro/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
index be5eed38c3be..fa26c95032dd 100644
--- a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
@@ -1,7 +1,7 @@
 { autoPatchelfHook, electron, fetchurl, makeDesktopItem, makeWrapper, nodePackages, nss, stdenv, xdg_utils, xorg }:
 
 stdenv.mkDerivation rec {
-  pname = "rambox-pro-${version}";
+  pname = "rambox-pro";
   version = "1.1.2";
 
   dontBuild = true;
