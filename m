From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/85] python: pyrtlsdr: 0.2.5 -> 0.2.7
Date: Mon, 01 Jan 2018 09:50:11 +0000
Message-ID: <33269.patch.7444a086f616@nixpkgs.nixlore.dev>
In-Reply-To: <33269@nixpkgs.nixlore.dev>
References: <33269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33269/commits/7444a086f6163d164c2779becca10666cdd8ec4c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrtlsdr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrtlsdr/default.nix b/pkgs/development/python-modules/pyrtlsdr/default.nix
index 274e5b61c14f..0d50686f8924 100644
--- a/pkgs/development/python-modules/pyrtlsdr/default.nix
+++ b/pkgs/development/python-modules/pyrtlsdr/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pyrtlsdr";
-  version = "0.2.5";
+  version = "0.2.7";
   name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "dd041143b68628c713c2227c78c40b0b4a0cb5d08df116f7bdc5f83c529be0e4";
+    sha256 = "7942fe2e7821d09206002ea7e820e694094b3f964885123eb6eee1167f39b8da";
   };
 
   buildInputs = [ pypandoc pandoc ];
