From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyslim: 1.1.1 -> 1.2.0
Date: Sat, 19 Dec 2026 15:15:11 +0000
Message-ID: <604700.patch.5099b0ca9911@nixpkgs.nixlore.dev>
In-Reply-To: <604700@nixpkgs.nixlore.dev>
References: <604700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604700/commits/5099b0ca9911806cc1bdcbdb3641dfa486054d43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyslim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyslim/default.nix b/pkgs/development/python-modules/pyslim/default.nix
index 48c20a42ca21..c3eb68b37087 100644
--- a/pkgs/development/python-modules/pyslim/default.nix
+++ b/pkgs/development/python-modules/pyslim/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "pyslim";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XPwEQnzdPflPsUm6UR5nTCISxYH28x6UIhcfqYupo5k=";
+    hash = "sha256-biH3tx+VcEBVyhbQ+bhYXno3cuKwANSO1IlKb0ZIiSY=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
