From: "Philip Horger" <campadrenalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update Hawkthorne game to v0.12.1 (bugfix)
Date: Fri, 24 Oct 2014 16:15:59 +0000
Message-ID: <4655.patch.b995c2a47921@nixpkgs.nixlore.dev>
In-Reply-To: <4655@nixpkgs.nixlore.dev>
References: <4655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4655/commits/b995c2a47921dba321d0726b76e683e1f29101b1
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/hawkthorne/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/hawkthorne/default.nix b/pkgs/games/hawkthorne/default.nix
index 5037e6a38c0a..e720211da30e 100644
--- a/pkgs/games/hawkthorne/default.nix
+++ b/pkgs/games/hawkthorne/default.nix
@@ -1,13 +1,13 @@
 { fetchgit, stdenv, love, curl, zip }:
 
 stdenv.mkDerivation rec {
-  version = "0.12.0";
+  version = "0.12.1";
   name = "hawkthorne-${version}";
 
   src = fetchgit {
     url = "https://github.com/hawkthorne/hawkthorne-journey.git";
-    rev = "b55738f2dc9f21d59fccf818fcb0fb957c0ba5d9";
-    sha256 = "18slzwb3j9zgz1sgp52fxy5yyahd1kg4qhx8qv6hd3bqr4j8g366";
+    rev = "610b9b3907b2a1b21da2ae926e4c7c4c9e19959b";
+    sha256 = "0n2fkk34wr3kyzfhz2mbrzn94vjivblqk2xaid5mj7ls0ymxbmgd";
   };
 
   buildInputs = [
