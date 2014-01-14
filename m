From: "Marco Maggesi" <maggesi@math.unifi.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update PolyML to version 5.5.1
Date: Tue, 14 Jan 2014 14:10:32 +0000
Message-ID: <1521.patch.aa8f36e23841@nixpkgs.nixlore.dev>
In-Reply-To: <1521@nixpkgs.nixlore.dev>
References: <1521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1521/commits/aa8f36e23841e59a15e2c7c548921edfb7032286
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/polyml/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
index dfdc50cd827c..b243b7e7a396 100644
--- a/pkgs/development/compilers/polyml/default.nix
+++ b/pkgs/development/compilers/polyml/default.nix
@@ -1,15 +1,11 @@
 {stdenv, fetchurl}:
 
-let
-  version = "5.4.1";
-in
-
 stdenv.mkDerivation {
-  name = "polyml-${version}";
+  name = "polyml-5.5.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/polyml/polyml.${version}.tar.gz";
-    sha256 = "514d1d07be487b783d4dfa29dbd550b3396640579ce135a9eb5a61f08e7f9cac";
+    url = "mirror://sourceforge/polyml/polyml.5.5.1.tar.gz";
+    sha256 = "16i0ir5mydl7381aijihkll19khp3z8dq0g2ja6k0pcbpkd0k06g";
   };
 
   meta = {
