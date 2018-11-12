From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python: pync: 1.4 -> 2.0.3
Date: Mon, 12 Nov 2018 13:19:33 +0000
Message-ID: <50269.patch.cad8742b5b49@nixpkgs.nixlore.dev>
In-Reply-To: <50269@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269/commits/cad8742b5b49bada554bea36f15cd51a3f7f62ea
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pync/default.nix b/pkgs/development/python-modules/pync/default.nix
index ad02b3f2f2fc..24d285423f17 100644
--- a/pkgs/development/python-modules/pync/default.nix
+++ b/pkgs/development/python-modules/pync/default.nix
@@ -7,13 +7,13 @@
 }:
 
 buildPythonPackage rec {
-  version  = "1.4";
+  version  = "2.0.3";
   pname = "pync";
   disabled = ! isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0lc1x0pai85avm1r452xnvxc12wijnhz87xv20yp3is9fs6rnkrh";
+    sha256 = "38b9e61735a3161f9211a5773c5f5ea698f36af4ff7f77fa03e8d1ff0caa117f";
   };
 
   buildInputs = [ pkgs.coreutils ];
