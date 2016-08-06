From: "laMudri" <lamudri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spotify: add mudri as maintainer
Date: Sat, 06 Aug 2016 13:06:56 +0000
Message-ID: <17557.patch.716591ea3b6a@nixpkgs.nixlore.dev>
In-Reply-To: <17557@nixpkgs.nixlore.dev>
References: <17557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17557/commits/716591ea3b6ae42d9bddd7c43abd840827ba5eb9
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
index 0038fad5dd8f..483527c8fa8c 100644
--- a/pkgs/applications/audio/spotify/default.nix
+++ b/pkgs/applications/audio/spotify/default.nix
@@ -104,6 +104,6 @@ stdenv.mkDerivation {
     homepage = https://www.spotify.com/;
     description = "Play music from the Spotify music service";
     license = stdenv.lib.licenses.unfree;
-    maintainers = with stdenv.lib.maintainers; [ eelco ftrvxmtrx sheenobu ];
+    maintainers = with stdenv.lib.maintainers; [ eelco ftrvxmtrx sheenobu mudri ];
   };
 }
