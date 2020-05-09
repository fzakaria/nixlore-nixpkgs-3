From: "Dmitry Kudriavtsev" <dkudriavtsev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] multimc: 0.6.7 -> 0.6.11
Date: Sat, 09 May 2020 19:37:25 +0000
Message-ID: <87421.patch.92d43c9279fb@nixpkgs.nixlore.dev>
In-Reply-To: <87421@nixpkgs.nixlore.dev>
References: <87421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87421/commits/92d43c9279fb00fbfde4214b23240927b5928ec8
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d44b9d302802e9352a03a885df465addfc1336d4)
---
 pkgs/games/multimc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index e6fa064f387c..bcdd950de4ad 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -4,12 +4,12 @@ let
   libpath = with xorg; stdenv.lib.makeLibraryPath [ libX11 libXext libXcursor libXrandr libXxf86vm libpulseaudio ];
 in mkDerivation rec {
   pname = "multimc";
-  version = "0.6.7";
+  version = "0.6.11";
   src = fetchFromGitHub {
     owner = "MultiMC";
     repo = "MultiMC5";
     rev = version;
-    sha256 = "1i160rmsdvrcnvlr6m2qjwkfx0lqnzrcifjkaklw96ina6z6cg2n";
+    sha256 = "1jkbmb4sgfk8d93f5l1vd9pkpvhq9sxacc61w0rvf5xmz0wnszmz";
     fetchSubmodules = true;
   };
   nativeBuildInputs = [ cmake file makeWrapper ];
