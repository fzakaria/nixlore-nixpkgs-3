From: "Calvin Pritchard" <pritchard.calvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NetLogo: 6.0.4 -> 6.1.1
Date: Thu, 21 Nov 2019 18:09:27 +0000
Message-ID: <73874.patch.1a8666981486@nixpkgs.nixlore.dev>
In-Reply-To: <73874@nixpkgs.nixlore.dev>
References: <73874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73874/commits/1a8666981486bea02b51ec0f9ddbc5059002b58a
X-GitHub-Login: cpritcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/netlogo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
index b412c4ef81a7..9b0279bd4d09 100644
--- a/pkgs/applications/science/misc/netlogo/default.nix
+++ b/pkgs/applications/science/misc/netlogo/default.nix
@@ -15,11 +15,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "netlogo";
-  version = "6.0.4";
+  version = "6.1.1";
 
   src = fetchurl {
     url = "https://ccl.northwestern.edu/netlogo/${version}/NetLogo-${version}-64.tgz";
-    sha256 = "0dcd9df4dfb218826a74f9df42163fa588908a1dfe58864106936f8dfb76acec";
+    sha256 = "1j08df68pgggxqkmpzd369w4h97q0pivmmljdb48hjghx7hacblp";
   };
 
   src1 = fetchurl {
