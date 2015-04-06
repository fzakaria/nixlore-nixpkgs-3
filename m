From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mopidy-spotify: 1.2.0 -> 1.3.0
Date: Mon, 06 Apr 2015 21:22:01 +0000
Message-ID: <7221.patch.fba10a6654d9@nixpkgs.nixlore.dev>
In-Reply-To: <7221@nixpkgs.nixlore.dev>
References: <7221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7221/commits/fba10a6654d9fdb3bbcc9fa5faf84e442895bae8
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy-spotify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy-spotify/default.nix b/pkgs/applications/audio/mopidy-spotify/default.nix
index b16e63dc421b..14818e60ccae 100644
--- a/pkgs/applications/audio/mopidy-spotify/default.nix
+++ b/pkgs/applications/audio/mopidy-spotify/default.nix
@@ -3,11 +3,11 @@
 pythonPackages.buildPythonPackage rec {
   name = "mopidy-spotify-${version}";
 
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchurl {
     url = "https://github.com/mopidy/mopidy-spotify/archive/v${version}.tar.gz";
-    sha256 = "1fgxakylsx0nggis11v6bxfy8h3dl1n1v86liyfcj0xazb1mx69m";
+    sha256 = "0pwgg9xw86sjhv6w735fm0k81v0lv3gqlidgw90hr47hc4wajnzx";
   };
 
   propagatedBuildInputs = [ mopidy pythonPackages.pyspotify ];
