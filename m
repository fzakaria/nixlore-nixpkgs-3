From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Change name -> pname to address feedback
Date: Sun, 28 Apr 2019 16:50:25 +0000
Message-ID: <60380.patch.a1ee0d6692ea@nixpkgs.nixlore.dev>
In-Reply-To: <60380@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380/commits/a1ee0d6692eaa24776e4ad7ea708a223534b7c33
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/rambox-pro/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
index c326d9c72535..be5eed38c3be 100644
--- a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
@@ -1,7 +1,7 @@
 { autoPatchelfHook, electron, fetchurl, makeDesktopItem, makeWrapper, nodePackages, nss, stdenv, xdg_utils, xorg }:
 
 stdenv.mkDerivation rec {
-  name = "rambox-pro-${version}";
+  pname = "rambox-pro-${version}";
   version = "1.1.2";
 
   dontBuild = true;
