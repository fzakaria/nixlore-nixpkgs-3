From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] mpd: 0.21.11 -> 0.21.12
Date: Wed, 13 Mar 2019 22:35:22 +0000
Message-ID: <57608.patch.05ea81d774f3@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608/commits/05ea81d774f3a8b27413585e7e1ab1f5375a30cc
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 2bd747b3bbdf..bf1bc495becd 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -101,13 +101,13 @@ let
 
     in stdenv.mkDerivation rec {
       pname = "mpd";
-      version = "0.21.11";
+      version = "0.21.12";
 
       src = fetchFromGitHub {
         owner  = "MusicPlayerDaemon";
         repo   = "MPD";
         rev    = "v${version}";
-        sha256 = "1ld2s0wyaz629j827ang1xm5i3l9kpwvjpya4vzh9gxr97fmbmlq";
+        sha256 = "0jglnym6ii5mnm3dyl0wa6r4y6aywzn456pflb2y75q3xyk0w1l3";
       };
 
       buildInputs = [ glib boost ]
