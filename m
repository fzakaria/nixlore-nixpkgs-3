From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add myself as mantainer
Date: Tue, 07 Jun 2016 21:20:21 +0000
Message-ID: <16055.patch.edb3334da8e1@nixpkgs.nixlore.dev>
In-Reply-To: <16055@nixpkgs.nixlore.dev>
References: <16055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16055/commits/edb3334da8e1a9966bfb8bf78c2c9990e8248f70
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/weka/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/weka/default.nix b/pkgs/applications/science/math/weka/default.nix
index dc3c98fce723..78ed209b1f6f 100644
--- a/pkgs/applications/science/math/weka/default.nix
+++ b/pkgs/applications/science/math/weka/default.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.cs.waikato.ac.nz/ml/weka/";
     description = "Collection of machine learning algorithms for data mining tasks";
     license = stdenv.lib.licenses.gpl2Plus;
+    maintainer = [stdenv.lib.maintainers.mimadrid];
   };
 }
