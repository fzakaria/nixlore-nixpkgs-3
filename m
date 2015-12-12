From: "Echo Nolan" <echo@echonolan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove Echo Nolan from maintainers
Date: Sat, 12 Dec 2015 14:02:33 +0000
Message-ID: <11656.patch.f01c56f109fe@nixpkgs.nixlore.dev>
In-Reply-To: <11656@nixpkgs.nixlore.dev>
References: <11656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11656/commits/f01c56f109fee28b282f7eb71ad0398157986865
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using Nix anymore.
---
 lib/maintainers.nix                                             | 1 -
 .../browsers/mozilla-plugins/flashplayer-11/default.nix         | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 596b8a49a10d..d1e2b100ab87 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -93,7 +93,6 @@
   elasticdog = "Aaron Bull Schaefer <aaron@elasticdog.com>";
   ellis = "Ellis Whitehead <nixos@ellisw.net>";
   ehmry = "Emery Hemingway <emery@vfemail.net>";
-  enolan = "Echo Nolan <echo@echonolan.net>";
   epitrochoid = "Mabry Cervin <mpcervin@uncg.edu>";
   ericbmerritt = "Eric Merritt <eric@afiniate.com>";
   ericsagnes = "Eric Sagnes <eric.sagnes@gmail.com>";
diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix
index fbf8f95a3882..7148764b2233 100644
--- a/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer-11/default.nix
@@ -91,6 +91,6 @@ stdenv.mkDerivation {
     description = "Adobe Flash Player browser plugin";
     homepage = http://www.adobe.com/products/flashplayer/;
     license = stdenv.lib.licenses.unfree;
-    maintainers = [ stdenv.lib.maintainers.enolan ];
+    maintainers = [];
   };
 }
