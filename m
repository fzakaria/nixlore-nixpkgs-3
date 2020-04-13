From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spring: 104.0.1-1482-gc4e1654 -> 104.0.1-1485-g1765770
Date: Mon, 13 Apr 2020 13:55:41 +0000
Message-ID: <85153.patch.e48fc225c381@nixpkgs.nixlore.dev>
In-Reply-To: <85153@nixpkgs.nixlore.dev>
References: <85153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85153/commits/e48fc225c381601ee6022dfcc5f22d2a128c1f70
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/spring/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
index 1d61d87f2bdc..11d815bfbd4e 100644
--- a/pkgs/games/spring/default.nix
+++ b/pkgs/games/spring/default.nix
@@ -9,16 +9,16 @@ stdenv.mkDerivation rec {
   pname = "spring";
   version = "104.0.1-${buildId}-g${shortRev}";
   # usually the latest in https://github.com/spring/spring/commits/maintenance
-  rev = "c4e1654d5d2758fb8bf8f5c9769dd4be2a3eb866";
+  rev = "176577006b3367a6ca3cafb8e7779af76429d655";
   shortRev = builtins.substring 0 7 rev;
-  buildId = "1482";
+  buildId = "1485";
 
   # taken from https://github.com/spring/spring/commits/maintenance
   src = fetchFromGitHub {
     owner = "spring";
     repo = "spring";
     inherit rev;
-    sha256 = "1rnpn8i4m5spkf3jjndz17ldh4h09q7bh6zaxzmpgxilh8gjdj92";
+    sha256 = "0p2bwbvy0chcd2mmhqwx04szkyjvz1p3aink5g63s3r4ghcqlrbr";
     fetchSubmodules = true;
   };
 
