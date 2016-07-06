From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liberal-crime-squad: 2016-05-08 -> 2016-07-06
Date: Wed, 06 Jul 2016 03:48:16 +0000
Message-ID: <16745.patch.d5c8d7112b3d@nixpkgs.nixlore.dev>
In-Reply-To: <16745@nixpkgs.nixlore.dev>
References: <16745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16745/commits/d5c8d7112b3d65e0ff9039c174ce5fa163208175
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/liberal-crime-squad/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/liberal-crime-squad/default.nix b/pkgs/games/liberal-crime-squad/default.nix
index 799b7ab43e78..1d50ea14551a 100644
--- a/pkgs/games/liberal-crime-squad/default.nix
+++ b/pkgs/games/liberal-crime-squad/default.nix
@@ -1,14 +1,14 @@
 { fetchFromGitHub, stdenv, ncurses, autoreconfHook, SDL2, SDL2_mixer }:
 
 stdenv.mkDerivation rec {
-  version = "2016-05-08";
+  version = "2016-07-06";
   name = "liberal-crime-squad-${version}";
 
   src = fetchFromGitHub {
     owner = "Kamal-Sadek";
     repo = "Liberal-Crime-Squad";
-    rev = "127d712";
-    sha256 = "1n16rmi2gm2mcnpp0ms1whj0nzcbfw52dnd90l52w4d1g4kqf1ck";
+    rev = "2ace84e";
+    sha256 = "0mcldn8ivlfyjfx22ygzcbbw3bzl0j6vi3g6jyj8jmcrni61mgmb";
   };
 
   buildInputs = [ ncurses autoreconfHook SDL2 SDL2_mixer ];
