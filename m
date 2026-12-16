From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.citeproc-py: 0.13.0 -> 0.13.2
Date: Wed, 16 Dec 2026 13:47:26 +0000
Message-ID: <603206.patch.5f3d917f51ad@nixpkgs.nixlore.dev>
In-Reply-To: <603206@nixpkgs.nixlore.dev>
References: <603206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603206/commits/5f3d917f51ad76f73436598530ed919bb18e0a4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/citeproc-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
index 21d390c9063f..ec60efdcee3e 100644
--- a/pkgs/development/python-modules/citeproc-py/default.nix
+++ b/pkgs/development/python-modules/citeproc-py/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "citeproc-py";
-  version = "0.13.0";
+  version = "0.13.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "citeproc_py";
     inherit version;
-    hash = "sha256-+JvLc2b2PT7ryrZmZ76BvnXWK25uBQ5YUED+Odp+Kpc=";
+    hash = "sha256-nwaBw7IOTKP8WQLNXBgBCVQ+j9VBgubGVnf1Gwpxvvs=";
   };
 
   build-system = [
