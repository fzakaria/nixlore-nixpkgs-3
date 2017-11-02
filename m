From: =?utf-8?q?Carlos_Jos=C3=A9_Ruiz-Henestrosa_Ruiz?= <ruizh.cj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skypeforlinux: 5.5.0.1 -> 8.10.76.2
Date: Thu, 02 Nov 2017 13:32:08 +0000
Message-ID: <31129.patch.53706b892a1e@nixpkgs.nixlore.dev>
In-Reply-To: <31129@nixpkgs.nixlore.dev>
References: <31129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31129/commits/53706b892a1e42903e52ac205f3bd6023c97a32a
X-GitHub-Login: cruizh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/skypeforlinux/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index bfccc4bfcb6c..15f418d1f945 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -4,7 +4,7 @@
 
 let
 
-  version = "5.5.0.1";
+  version = "8.10.76.2";
 
   rpath = stdenv.lib.makeLibraryPath [
     alsaLib
@@ -54,7 +54,7 @@ let
     if stdenv.system == "x86_64-linux" then
       fetchurl {
         url = "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb";
-        sha256 = "1r65qlsjwp0n0fmlhvbp71h03b3x73r26jk9f4q687sjqnzmkvcr";
+        sha256 = "1i93wrd8k1lxknyl9zfxqn4y4x5x5szgd4bc02jcdwb5334xb3yq";
       }
     else
       throw "Skype for linux is not supported on ${stdenv.system}";
