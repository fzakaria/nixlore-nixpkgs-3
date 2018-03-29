From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_bootstrap: 1.4-20161024 -> 1.4-20170531
Date: Thu, 29 Mar 2018 21:52:42 +0000
Message-ID: <38080.patch.168122731880@nixpkgs.nixlore.dev>
In-Reply-To: <38080@nixpkgs.nixlore.dev>
References: <38080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38080/commits/168122731880a7511d4cfc6c4fd0db1d2b755e80
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.4.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/go/1.4.nix b/pkgs/development/compilers/go/1.4.nix
index b8c283fef07e..d357529aca3c 100644
--- a/pkgs/development/compilers/go/1.4.nix
+++ b/pkgs/development/compilers/go/1.4.nix
@@ -9,12 +9,12 @@ in
 
 stdenv.mkDerivation rec {
   name = "go-${version}";
-  version = "1.4-bootstrap-20161024";
-  revision = "79d85a4965ea7c46db483314c3981751909d7883";
+  version = "1.4-bootstrap-20170531";
+  revision = "d6bb5454a7855fb87e84117b1bc95b0a71d35cab";
 
   src = fetchurl {
     url = "https://github.com/golang/go/archive/${revision}.tar.gz";
-    sha256 = "1ljbllwjysya323xxm9s792z8y9jdw19n8sj3mlc8picjclrx5xf";
+    sha256 = "0v8x14zah6a8db3gnxv2wiqx8h7k89zgn6m8r0jqg0q3i4blsxy5";
   };
 
   nativeBuildInputs = [ pkgconfig ];
