From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] btchip: 0.1.27 -> 0.1.28
Date: Sun, 20 May 2018 13:50:19 +0000
Message-ID: <40816.patch.8d742a376219@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816/commits/8d742a376219f99220848a9a030ab77d0f00fc71
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btchip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/btchip/default.nix b/pkgs/development/python-modules/btchip/default.nix
index 5e0f661e7d09..6e2e703dd569 100644
--- a/pkgs/development/python-modules/btchip/default.nix
+++ b/pkgs/development/python-modules/btchip/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "btchip-python";
-  version = "0.1.27";
+  version = "0.1.28";
   name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0aq3wg63w49rl3wrby67284ccdr504cam2w5yhdr1n5jpcd992p5";
+    sha256 = "10yxwlsr99gby338rsnczkfigcy36fiajpkr6f44438qlvbx02fs";
   };
 
   propagatedBuildInputs = [ hidapi pyscard ecdsa ];
