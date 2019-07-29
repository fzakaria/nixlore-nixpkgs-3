From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbe: unstable-2019-05-15 -> unstable-2019-07-11
Date: Mon, 29 Jul 2019 14:22:42 +0000
Message-ID: <65557.patch.3345872bb4d1@nixpkgs.nixlore.dev>
In-Reply-To: <65557@nixpkgs.nixlore.dev>
References: <65557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65557/commits/3345872bb4d1722f4640cd137333f255f1c32c90
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/qbe/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/qbe/default.nix b/pkgs/development/compilers/qbe/default.nix
index d7315b73c9b5..8926fced482d 100644
--- a/pkgs/development/compilers/qbe/default.nix
+++ b/pkgs/development/compilers/qbe/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation {
   pname = "qbe";
-  version = "unstable-2019-05-15";
+  version = "unstable-2019-07-11";
 
   src = fetchgit {
     url = "git://c9x.me/qbe.git";
-    rev = "acc3af47330fd6610cf0fbdb28e9fbd05160888f";
-    sha256 = "1c8ynqbakgz3hfdcyhwdmz7i1hnyd9m25f9y47sc21bvxwfrbzpi";
+    rev = "7bf08ff50729037c8820b26d085905175b5593c8";
+    sha256 = "0w1yack5ky6x6lbw8vn6swsy8s90n6ny0jpkw0866ja677z7qz34";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
