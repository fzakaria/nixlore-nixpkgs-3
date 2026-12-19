From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.types-markdown: 3.11.4.20261206 -> 3.11.4.20261217
Date: Sat, 19 Dec 2026 09:40:05 +0000
Message-ID: <604580.patch.505b29a03270@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/505b29a03270acd9e67e8fbefa72b417ffcde3ba
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-markdown/default.nix b/pkgs/development/python-modules/types-markdown/default.nix
index 46806355cc04..d3973fb03c7b 100644
--- a/pkgs/development/python-modules/types-markdown/default.nix
+++ b/pkgs/development/python-modules/types-markdown/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-markdown";
-  version = "3.11.4.20261206";
+  version = "3.11.4.20261217";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_markdown";
     inherit (finalAttrs) version;
-    hash = "sha256-vMSVKWJYc2/Gat47VcwXkauCNNPegnJSTCUoFHIsUrw=";
+    hash = "sha256-lJwN0zk/ZFMUp1ryq30Glha3fYun2yVA8GYYXwKSDAY=";
   };
 
   build-system = [ setuptools ];
