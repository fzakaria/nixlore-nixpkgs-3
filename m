From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] mpd: 0.21.14 -> 0.21.15
Date: Wed, 13 Mar 2019 22:35:27 +0000
Message-ID: <57608.patch.c3011fcfcc9d@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608/commits/c3011fcfcc9d1fa43fbfa5b54c6ecd3156bb7a78
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index a7555628a456..8a065bb22b96 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -102,13 +102,13 @@ let
 
     in stdenv.mkDerivation rec {
       pname = "mpd";
-      version = "0.21.14";
+      version = "0.21.15";
 
       src = fetchFromGitHub {
         owner  = "MusicPlayerDaemon";
         repo   = "MPD";
         rev    = "v${version}";
-        sha256 = "1cqvdhhwb8809l7jawn0kgd25wj2icwv918jdxi3zr57d5h17g4b";
+        sha256 = "0rx848l5siy819lhhj060xz57mssg6qvldyvh2vbz32nzjymqv3x";
       };
 
       buildInputs = [ glib boost ]
