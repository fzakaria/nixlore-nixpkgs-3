From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mindustry: 99 -> 100
Date: Wed, 30 Oct 2019 16:01:39 +0000
Message-ID: <72306.patch.7279c95b6b33@nixpkgs.nixlore.dev>
In-Reply-To: <72306@nixpkgs.nixlore.dev>
References: <72306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72306/commits/7279c95b6b33492b7e8ab959fb27aa3bf70b12c7
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mindustry/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
index c15d0ad4f5a9..de994430ead1 100644
--- a/pkgs/games/mindustry/default.nix
+++ b/pkgs/games/mindustry/default.nix
@@ -19,14 +19,14 @@ let
   # Note: when raising the version, ensure that all SNAPSHOT versions in
   # build.gradle are replaced by a fixed version
   # (the current one at the time of release) (see postPatch).
-  version = "99";
+  version = "100";
   buildVersion = makeBuildVersion version;
 
   src = fetchFromGitHub {
     owner = "Anuken";
     repo = "Mindustry";
     rev = "v${version}";
-    sha256 = "14zxmqfzn1va0im7846cfilhglzcbxd46nn9ilahkqi6lyl4c1fm";
+    sha256 = "1m3nz2z98c1jsqca3mv1ybv2z2f844wa4b2d5pnrididaxdbn42v";
   };
 
   desktopItem = makeDesktopItem {
@@ -65,7 +65,7 @@ let
     '';
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "0drx1y35za07bm7xwsl9va9kbz87qa4i5w462lywzmc08aissv04";
+    outputHash = "11a9h9gf69nn86z4w1v6wb0k7ann4wzwxp4f4ylc87dk8xpvsalw";
   };
 
 in stdenv.mkDerivation rec {
