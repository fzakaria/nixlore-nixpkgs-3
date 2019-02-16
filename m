From: "Tomasz Dziopa" <tomek.dziopa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.hypothesis 3.79.3 -> 4.5.11
Date: Sat, 16 Feb 2019 11:39:32 +0000
Message-ID: <55897.patch.4acc4f6453ab@nixpkgs.nixlore.dev>
In-Reply-To: <55897@nixpkgs.nixlore.dev>
References: <55897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55897/commits/4acc4f6453ab35baee6f7a7df7266d673b5306c8
X-GitHub-Login: tomecki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 71eced5c7eeb..049b89ff2bdf 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
   # pytz fake_factory django numpy pytest
   # If you need these, you can just add them to your environment.
 
-  version = "3.79.3";
+  version = "4.5.11";
   pname = "hypothesis";
 
   # Use github tarballs that includes tests
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "HypothesisWorks";
     repo = "hypothesis-python";
     rev = "hypothesis-python-${version}";
-    sha256 = "1ay0kwh5315scv7yz9xxrr7shynyx6flgplc1qzbz3j21cyx3yn7";
+    sha256 = "0mwmadsd03p1z4arf2cs0bm7kkgqxiawz3i15lm8sbdh1hnb8nhr";
   };
 
   postUnpack = "sourceRoot=$sourceRoot/hypothesis-python";
