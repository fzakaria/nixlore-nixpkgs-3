From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bayscan: set meta.license to gpl3
Date: Fri, 06 Sep 2019 08:35:58 +0000
Message-ID: <68191.patch.41011fb49961@nixpkgs.nixlore.dev>
In-Reply-To: <68191@nixpkgs.nixlore.dev>
References: <68191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68191/commits/41011fb49961505f64d79a81e1ac884b1a7cd203
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/bayescan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/bayescan/default.nix b/pkgs/applications/science/biology/bayescan/default.nix
index cbccc8fe3f10..4e216fbdbe63 100644
--- a/pkgs/applications/science/biology/bayescan/default.nix
+++ b/pkgs/applications/science/biology/bayescan/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "Detecting natural selection from population-based genetic data";
     homepage = "http://cmpg.unibe.ch/software/BayeScan";
-    license = licenses.gpl2;
+    license = licenses.gpl3;
     maintainers = [ maintainers.bzizou ];
     platforms = stdenv.lib.platforms.all;
   };
