From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python: smartdc: 0.1.12 -> 0.2.0
Date: Sun, 04 Nov 2018 10:43:25 +0000
Message-ID: <49741.patch.1faf0127f39a@nixpkgs.nixlore.dev>
In-Reply-To: <49741@nixpkgs.nixlore.dev>
References: <49741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49741/commits/1faf0127f39a5d3fadb38c9264eedcd1fab4a050
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smartdc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smartdc/default.nix b/pkgs/development/python-modules/smartdc/default.nix
index e22c99651e63..50667ce93987 100644
--- a/pkgs/development/python-modules/smartdc/default.nix
+++ b/pkgs/development/python-modules/smartdc/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "smartdc";
-  version = "0.1.12";
+  version = "0.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "36206f4fddecae080c66faf756712537e650936b879abb23a8c428731d2415fe";
+    sha256 = "6ffd866fb98386324e189e24d4f7532f66c1b20eece35ca1a6cb4b2a2639fc85";
   };
 
   propagatedBuildInputs = [ requests http_signature ];
