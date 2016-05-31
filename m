From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] rdmd: 2.067.0 -> 2.071.0
Date: Tue, 31 May 2016 10:52:45 +0000
Message-ID: <15856.patch.353104a48637@nixpkgs.nixlore.dev>
In-Reply-To: <15856@nixpkgs.nixlore.dev>
References: <15856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15856/commits/353104a486375e927d39b009b9a6f1b2036a2c8e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rdmd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rdmd/default.nix b/pkgs/development/compilers/rdmd/default.nix
index 38473897698d..bd42ea133fdc 100644
--- a/pkgs/development/compilers/rdmd/default.nix
+++ b/pkgs/development/compilers/rdmd/default.nix
@@ -1,13 +1,13 @@
 {stdenv, lib, fetchurl, dmd}:
 
 stdenv.mkDerivation {
-  name = "rdmd-2.067.0";
+  name = "rdmd-2.071.0";
 
   buildInputs = [ dmd ];
 
   src = fetchurl {
-    url = "https://github.com/D-Programming-Language/tools/archive/v2.067.0.tar.gz";
-    sha256 = "2702ecda0427c675084d9b688449bc8c8392fd73e30257d79e2488640d5a9982";
+    url = "https://github.com/D-Programming-Language/tools/archive/v2.071.0.tar.gz";
+    sha256 = "0hf4sbpviwjg8n1sh212v42017jxhwghr5dw79rcmqjyp16487z4";
   };
 
   buildPhase = ''
