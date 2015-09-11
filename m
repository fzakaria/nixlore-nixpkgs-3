From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythin-sphinx_rtd_update: 0.1.7 -> 0.1.8
Date: Fri, 11 Sep 2015 23:11:59 +0000
Message-ID: <9807.patch.47cd462823e5@nixpkgs.nixlore.dev>
In-Reply-To: <9807@nixpkgs.nixlore.dev>
References: <9807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9807/commits/47cd462823e5bcbf2bdec2e1fbe6bd7b098ac0bd
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c071831a837d..7d0b230e68a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13955,11 +13955,11 @@ let
 
 
   sphinx_rtd_theme = buildPythonPackage (rec {
-    name = "sphinx_rtd_theme-0.1.7";
+    name = "sphinx_rtd_theme-0.1.8";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/s/sphinx_rtd_theme/${name}.tar.gz";
-      md5 = "3ffe014445195705968d899c38b305fd";
+      sha256 = "12mnb7qscr07mllmyyqfpx37778sr21m8663b4fivnk17bnk7xkl";
     };
 
     postPatch = ''
