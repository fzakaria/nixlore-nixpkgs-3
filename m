From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkabber: update version
Date: Mon, 09 Feb 2015 10:13:21 +0000
Message-ID: <6258.patch.a52db30bdb7c@nixpkgs.nixlore.dev>
In-Reply-To: <6258@nixpkgs.nixlore.dev>
References: <6258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6258/commits/a52db30bdb7cd8f657bd2e57481c3ee7693c85af
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/tkabber/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/tkabber/default.nix b/pkgs/applications/networking/instant-messengers/tkabber/default.nix
index 8b6b3893311e..2b3703bc2799 100644
--- a/pkgs/applications/networking/instant-messengers/tkabber/default.nix
+++ b/pkgs/applications/networking/instant-messengers/tkabber/default.nix
@@ -7,16 +7,16 @@
 with stdenv.lib;
 
 let
-  version = "1.0";
+  version = "1.1";
 
   main = {
     name = "tkabber";
-    sha256 = "49ee6e897dfe52ebac256531b54955e6b39223f606a9b8ad63a52475389db206";
+    sha256 = "1ip0mi2icqkjxiam4qj1qcynnz9ck1ggzcbcqyjj132hakd855a2";
   };
 
   plugins = {
     name = "tkabber-plugins";
-    sha256 = "d61251dc664f0bfa8534e578096dede9a7bb7d4f2620489f8d2c43d36cd61ba9";
+    sha256 = "1dr12rh4vs1w1bga45k4ijgxs39801c1k4z3b892pn1dwv84il5y";
   };
 
   tclLibraries = [ bwidget tcllib tcltls tclgpg ];
