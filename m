From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@maschinenpsychologe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unison: 2.48.3 -> 2.48.4
Date: Sat, 23 Jul 2016 16:44:47 +0000
Message-ID: <17209.patch.49cab16fd394@nixpkgs.nixlore.dev>
In-Reply-To: <17209@nixpkgs.nixlore.dev>
References: <17209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17209/commits/49cab16fd3947b2d39e20408926c85e89561ca8c
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Maximilian Güntner <code@maschinenpsychologe.de>
---
 pkgs/applications/networking/sync/unison/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
index 475d0ae466c3..4cd8c998d419 100644
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ b/pkgs/applications/networking/sync/unison/default.nix
@@ -3,10 +3,10 @@
 
 stdenv.mkDerivation (rec {
 
-  name = "unison-2.48.3";
+  name = "unison-2.48.4";
   src = fetchurl {
     url = "http://www.seas.upenn.edu/~bcpierce/unison/download/releases/stable/${name}.tar.gz";
-    sha256 = "10sln52rnnsj213jy3166m0q97qpwnrwl6mm529xfy10x3xkq3gl";
+    sha256 = "30aa53cd671d673580104f04be3cf81ac1e20a2e8baaf7274498739d59e99de8";
   };
 
   buildInputs = [ ocaml makeWrapper ncurses ];
