From: "Artjom Vejsel" <akawolf0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qtox: 20150624 -> 20150821
Date: Fri, 21 Aug 2015 16:54:53 +0000
Message-ID: <9388.patch.c9ca9db21367@nixpkgs.nixlore.dev>
In-Reply-To: <9388@nixpkgs.nixlore.dev>
References: <9388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9388/commits/c9ca9db21367bda2e114e82931985f941fcc8f19
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/qtox/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/qtox/default.nix b/pkgs/applications/networking/instant-messengers/qtox/default.nix
index 647e0da37192..5c8a03eb8efc 100644
--- a/pkgs/applications/networking/instant-messengers/qtox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/qtox/default.nix
@@ -3,12 +3,12 @@
   pango, atk, qrencode, ffmpeg, filter-audio, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  name = "qtox-dev-20150624";
+  name = "qtox-dev-20150821";
 
   src = fetchgit {
       url = "https://github.com/tux3/qTox.git";
-      rev = "9f386135a2cf428d2802b158c70be4beee5abf86";
-      sha256 = "1m2y50q5yim1q75k48cy5daq5qm77cvb3kcla7lpqv54xnfdwxk8";
+      rev = "2f6b5e052f2a625d506e83f880c5d68b49118f95";
+      md5 = "b2f9cf283136b6e558876ca2e6d128a3";
   };
 
   buildInputs =
@@ -49,4 +49,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ viric jgeerds ];
     platforms = platforms.all;
   };
-}
\ No newline at end of file
+}
