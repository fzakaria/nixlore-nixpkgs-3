From: "koral" <chahine.moreau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyqt5: 5.11.3 -> 5.12.3
Date: Sun, 28 Jul 2019 09:18:59 +0000
Message-ID: <65501.patch.cdcb4f487e42@nixpkgs.nixlore.dev>
In-Reply-To: <65501@nixpkgs.nixlore.dev>
References: <65501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65501/commits/cdcb4f487e425538e88d289066217ace612fcd19
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/5.x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 288f35f23524..c84171ff5b91 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -13,12 +13,12 @@ let
 
 in buildPythonPackage rec {
   pname = "PyQt";
-  version = "5.11.3";
+  version = "5.12.3";
   format = "other";
 
   src = fetchurl {
-    url = "mirror://sourceforge/pyqt/PyQt5/PyQt-${version}/PyQt5_gpl-${version}.tar.gz";
-    sha256 = "0wqh4srqkcc03rvkwrcshaa028psrq58xkys6npnyhqxc0apvdf9";
+    url = "https://www.riverbankcomputing.com/static/Downloads/PyQt5/${version}/PyQt5_gpl-${version}.tar.gz";
+    sha256 = "041155bdzp57jy747p5d59740c55yy3241cy1x2lgcdsvqvzmc0d";
   };
 
   outputs = [ "out" "dev" ];
