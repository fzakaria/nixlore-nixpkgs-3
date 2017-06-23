From: "Aleksey Zhukov" <drdaeman@drdaeman.pp.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] pycharm-community: 2017.1 -> 2017.1.3
Date: Fri, 23 Jun 2017 16:28:53 +0000
Message-ID: <26793.patch.958443e0147f@nixpkgs.nixlore.dev>
In-Reply-To: <26793@nixpkgs.nixlore.dev>
References: <26793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26793/commits/958443e0147f24cfbfb020062bf6aec8bc7a44a5
X-GitHub-Login: hirnpfirsich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1844f480b318fbcde8dcf6a9bd1300fac774e63)
---
 pkgs/applications/editors/jetbrains/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index ec6102dad53a..fd20c680d943 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -256,12 +256,12 @@ in
 
   pycharm-community = buildPycharm rec {
     name = "pycharm-community-${version}";
-    version = "2017.1";
+    version = "2017.1.3";
     description = "PyCharm Community Edition";
     license = stdenv.lib.licenses.asl20;
     src = fetchurl {
       url = "https://download.jetbrains.com/python/${name}.tar.gz";
-      sha256 = "14p6f15n0927awgpsdsdqgmdfbbwkykrw5xggz5hnfl7d05i4sb6";
+      sha256 = "06sai589zli5xaggfk4g0j0grbw9mya9qlwabmxh9414qq3bzvbd";
     };
     wmClass = "jetbrains-pycharm-ce";
   };
