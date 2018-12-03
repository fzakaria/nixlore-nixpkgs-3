From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python: histbook: 1.2.4 -> 1.2.5
Date: Mon, 03 Dec 2018 11:21:20 +0000
Message-ID: <51444.patch.86045f21393b@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444/commits/86045f21393b71871c39538fbbcbca650f463f08
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/histbook/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/histbook/default.nix b/pkgs/development/python-modules/histbook/default.nix
index 43a1cb2fbc29..c9ea7010a6f0 100644
--- a/pkgs/development/python-modules/histbook/default.nix
+++ b/pkgs/development/python-modules/histbook/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "histbook";
-  version = "1.2.4";
+  version = "1.2.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "864b2943005d6be0c889504c6e1090fea2036c9557837e06ca83d06590037c49";
+    sha256 = "76d1f143f8abccf5539029fbef8133db84f377fc7752ac9e7e6d19ac9a277967";
   };
 
   propagatedBuildInputs = [ numpy pandas ];
