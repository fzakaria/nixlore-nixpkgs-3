From: "Ales Huzik" <me@aguzik.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skypeforlinux: 8.11.0.4 -> 8.13.76.4
Date: Fri, 15 Dec 2017 06:18:09 +0000
Message-ID: <32699.patch.ded762bfc71b@nixpkgs.nixlore.dev>
In-Reply-To: <32699@nixpkgs.nixlore.dev>
References: <32699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32699/commits/ded762bfc71b9397676aeaecb88e2a70a037f9ce
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/skypeforlinux/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index 2e60f9418561..e5b72f88353b 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -4,7 +4,7 @@
 
 let
 
-  version = "8.11.0.4";
+  version = "8.13.76.4";
 
   rpath = stdenv.lib.makeLibraryPath [
     alsaLib
@@ -55,7 +55,7 @@ let
     if stdenv.system == "x86_64-linux" then
       fetchurl {
         url = "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb";
-        sha256 = "1chwc4rqcwwim03n6nski5dar33bb1gnadbvcjg6gln3xqr0ipib";
+        sha256 = "1ya8fpv41kiaihllbajj2jwk3sixbjhkr3pl1la5sws2rfivxmra";
       }
     else
       throw "Skype for linux is not supported on ${stdenv.system}";
