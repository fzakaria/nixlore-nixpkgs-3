From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] mpd: 0.21.12 -> 0.21.14
Date: Wed, 13 Mar 2019 22:35:24 +0000
Message-ID: <57608.patch.12597c81bc81@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608/commits/12597c81bc81335c0cb51fe04be6bc600b2608e3
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index bf1bc495becd..0ab60aeb22a5 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -101,13 +101,13 @@ let
 
     in stdenv.mkDerivation rec {
       pname = "mpd";
-      version = "0.21.12";
+      version = "0.21.14";
 
       src = fetchFromGitHub {
         owner  = "MusicPlayerDaemon";
         repo   = "MPD";
         rev    = "v${version}";
-        sha256 = "0jglnym6ii5mnm3dyl0wa6r4y6aywzn456pflb2y75q3xyk0w1l3";
+        sha256 = "1cqvdhhwb8809l7jawn0kgd25wj2icwv918jdxi3zr57d5h17g4b";
       };
 
       buildInputs = [ glib boost ]
