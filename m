From: "Tadas Barzdzius" <retrry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove obsolete part of comment
Date: Mon, 30 Mar 2015 12:57:49 +0000
Message-ID: <7086.patch.fbbd0df8b026@nixpkgs.nixlore.dev>
In-Reply-To: <7086@nixpkgs.nixlore.dev>
References: <7086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7086/commits/fbbd0df8b02667abd3b851ee6e122decc364145f
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
index 37052a625d42..162de7b7ef93 100644
--- a/pkgs/applications/audio/spotify/default.nix
+++ b/pkgs/applications/audio/spotify/default.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation {
       ln -s ${nspr}/lib/libplc4.so $libdir/libplc4.so.0d
       ''}
 
-      # Work around Spotify trying to open libudev.so.1 (which we don't have)
+      # Work around Spotify trying to open libudev.so.1
       ln -s ${udev}/lib/libudev.so.1 $libdir/libudev.so.1
 
       mkdir -p $out/bin
