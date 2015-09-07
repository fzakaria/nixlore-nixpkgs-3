From: "Simon Vandel Sillesen" <simon.vandel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassx2: 2.0-beta1 -> 2.0-beta2
Date: Mon, 07 Sep 2015 20:07:46 +0000
Message-ID: <9700.patch.5dd30c6c4d81@nixpkgs.nixlore.dev>
In-Reply-To: <9700@nixpkgs.nixlore.dev>
References: <9700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9700/commits/5dd30c6c4d8135ae3e03041ef23db4d884bca89f
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassx/2.0.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/keepassx/2.0.nix b/pkgs/applications/misc/keepassx/2.0.nix
index ff61ea5d0103..6a5ce9fd6043 100644
--- a/pkgs/applications/misc/keepassx/2.0.nix
+++ b/pkgs/applications/misc/keepassx/2.0.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, cmake, libgcrypt, qt4, xlibs, ... }:
 
 stdenv.mkDerivation {
-  name = "keepassx2-2.0beta1";
+  name = "keepassx2-2.0beta2";
   src = fetchurl {
-    url = "https://github.com/keepassx/keepassx/archive/2.0-beta1.tar.gz";
-    sha256 = "1wnbk9laixz16lmchr1lnv8m9i6rkxv6slnx8f0fyczx90y97qdw";
+    url = "https://github.com/keepassx/keepassx/archive/2.0-beta2.tar.gz";
+    sha256 = "0ljf9ws3wh62zd0gyb0vk2qw6pqsmxrlybrfs5mqahf44q92ca2q";
   };
 
   buildInputs = [ cmake libgcrypt qt4 xlibs.libXtst ];
