From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mindustry: 100 -> 101
Date: Wed, 30 Oct 2019 16:01:40 +0000
Message-ID: <72306.patch.9a306c29e9da@nixpkgs.nixlore.dev>
In-Reply-To: <72306@nixpkgs.nixlore.dev>
References: <72306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72306/commits/9a306c29e9dae1a569d5591f7b35cccd4e3e98cf
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mindustry/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
index de994430ead1..d0afeca1d2d5 100644
--- a/pkgs/games/mindustry/default.nix
+++ b/pkgs/games/mindustry/default.nix
@@ -19,14 +19,14 @@ let
   # Note: when raising the version, ensure that all SNAPSHOT versions in
   # build.gradle are replaced by a fixed version
   # (the current one at the time of release) (see postPatch).
-  version = "100";
+  version = "101";
   buildVersion = makeBuildVersion version;
 
   src = fetchFromGitHub {
     owner = "Anuken";
     repo = "Mindustry";
     rev = "v${version}";
-    sha256 = "1m3nz2z98c1jsqca3mv1ybv2z2f844wa4b2d5pnrididaxdbn42v";
+    sha256 = "0ynrc5g3iyflz1bkc6q8n5yk30cl4jdqnzlkvh408l7p7k6adz0d";
   };
 
   desktopItem = makeDesktopItem {
@@ -65,7 +65,7 @@ let
     '';
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "11a9h9gf69nn86z4w1v6wb0k7ann4wzwxp4f4ylc87dk8xpvsalw";
+    outputHash = "06kcanp4bvzq3d8svl1l3f8r04fw6azrfzxs2vc2nxgi8p2x2v4y";
   };
 
 in stdenv.mkDerivation rec {
