From: "Nathaniel Baxter" <nathaniel.baxter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gecode: update from 4.3.3 to 4.4.0
Date: Tue, 14 Apr 2015 08:03:35 +0000
Message-ID: <7373.patch.4b7d390c9274@nixpkgs.nixlore.dev>
In-Reply-To: <7373@nixpkgs.nixlore.dev>
References: <7373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7373/commits/4b7d390c9274f2f3e8cc4047b35fd60d1c84c908
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gecode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gecode/default.nix b/pkgs/development/libraries/gecode/default.nix
index c0deb2d5fca6..ee7b12de5027 100644
--- a/pkgs/development/libraries/gecode/default.nix
+++ b/pkgs/development/libraries/gecode/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "gecode-${version}";
-  version = "4.3.3";
+  version = "4.4.0";
 
   src = fetchurl {
     url = "http://www.gecode.org/download/${name}.tar.gz";
-    sha256 = "1nxcv32pqmf7fsdpa8zp482i8a1nhrfppqaimymcxvxjgxzmpj1i";
+    sha256 = "0akqjzy6pd229mn0lhpdbyc4wbazhprkd5ijqs99z68bj3b9h0s3";
   };
 
   buildInputs = [ perl ];
