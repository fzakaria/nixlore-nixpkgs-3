From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dsl2html: 0.2.0 -> 1.0.1
Date: Tue, 29 Dec 2026 15:31:09 +0000
Message-ID: <608974.patch.9b6813a9f2fe@nixpkgs.nixlore.dev>
In-Reply-To: <608974@nixpkgs.nixlore.dev>
References: <608974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608974/commits/9b6813a9f2feda9467f548bc1cb7f25eb7814dbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dsl2html/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dsl2html/default.nix b/pkgs/development/python-modules/dsl2html/default.nix
index fa8fc2af0e19..b461dfc19564 100644
--- a/pkgs/development/python-modules/dsl2html/default.nix
+++ b/pkgs/development/python-modules/dsl2html/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "dsl2html";
-  version = "0.2.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GIJgkUbnU3eRkBgkguAINgMH1YnDSs5I9gIdQWvmVc0=";
+    hash = "sha256-sPTdEpSdoMOa4LVqQnNLevmwi1WVnMlQfe3RdCJ/tU4=";
   };
 
   build-system = [ setuptools ];
