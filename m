From: "Marc Nickert" <marcnnn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cvc4 hash changed
Date: Fri, 12 May 2017 16:09:33 +0000
Message-ID: <25742.patch.372e626e801f@nixpkgs.nixlore.dev>
In-Reply-To: <25742@nixpkgs.nixlore.dev>
References: <25742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25742/commits/372e626e801f44960c6da1a30846bee2c2278274
X-GitHub-Login: marcnnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cvc4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/cvc4/default.nix b/pkgs/applications/science/logic/cvc4/default.nix
index 91ee4e418995..7d6c2c8287d0 100644
--- a/pkgs/applications/science/logic/cvc4/default.nix
+++ b/pkgs/applications/science/logic/cvc4/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://cvc4.cs.nyu.edu/builds/src/cvc4-${version}.tar.gz";
-    sha256 = "15wz0plfc9q8acrwq1ljgsgqmh8pyz5alzv5xpchvv9w76lvj2zf";
+    sha256 = "13dzigync44pfd3ppdapyd7zamfqv6kgiwcrvnds0piyar87g5w4";
   };
 
   buildInputs = [ gmp cln pkgconfig readline swig libantlr3c boost jdk autoreconfHook python2 ];
