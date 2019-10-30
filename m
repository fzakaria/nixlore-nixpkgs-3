From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mindustry: 101 -> 101.1
Date: Wed, 30 Oct 2019 16:01:41 +0000
Message-ID: <72306.patch.69ee4d70d0e4@nixpkgs.nixlore.dev>
In-Reply-To: <72306@nixpkgs.nixlore.dev>
References: <72306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72306/commits/69ee4d70d0e4c939da14caa77a59feda67385d9e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mindustry/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
index d0afeca1d2d5..6d268893d2b1 100644
--- a/pkgs/games/mindustry/default.nix
+++ b/pkgs/games/mindustry/default.nix
@@ -19,14 +19,14 @@ let
   # Note: when raising the version, ensure that all SNAPSHOT versions in
   # build.gradle are replaced by a fixed version
   # (the current one at the time of release) (see postPatch).
-  version = "101";
+  version = "101.1";
   buildVersion = makeBuildVersion version;
 
   src = fetchFromGitHub {
     owner = "Anuken";
     repo = "Mindustry";
     rev = "v${version}";
-    sha256 = "0ynrc5g3iyflz1bkc6q8n5yk30cl4jdqnzlkvh408l7p7k6adz0d";
+    sha256 = "1rbsc8srg2a0mjhi3w6p3q94f7nifqp3w4x565g4g9fq5ksfrsmi";
   };
 
   desktopItem = makeDesktopItem {
@@ -65,7 +65,7 @@ let
     '';
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "06kcanp4bvzq3d8svl1l3f8r04fw6azrfzxs2vc2nxgi8p2x2v4y";
+    outputHash = "1ydkpj48vy7pnhhmhbjr8kbf71dm6zzb45mc18xfamaji4jc3m38";
   };
 
 in stdenv.mkDerivation rec {
