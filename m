From: "Roman Volosatovs" <roman@thethingsnetwork.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] go: 1.12.5 -> 1.12.6
Date: Mon, 26 Aug 2019 08:48:27 +0000
Message-ID: <67485.patch.e65062aa1f7f@nixpkgs.nixlore.dev>
In-Reply-To: <67485@nixpkgs.nixlore.dev>
References: <67485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67485/commits/e65062aa1f7f4ab1cc7d10726f51a96eef8b2f10
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.12.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.12.nix b/pkgs/development/compilers/go/1.12.nix
index d08f61e69d75..6c1cd2a3e62f 100644
--- a/pkgs/development/compilers/go/1.12.nix
+++ b/pkgs/development/compilers/go/1.12.nix
@@ -29,11 +29,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "go";
-  version = "1.12.5";
+  version = "1.12.6";
 
   src = fetchurl {
     url = "https://dl.google.com/go/go${version}.src.tar.gz";
-    sha256 = "1s034pr60h20lsw171vbzqxqvcqn0s04dxfyqczyfcmkrf4g199a";
+    sha256 = "1jmlj8pygg4hjpkziicihcf76lz61w1qljdpm3hqlqsmfk65qv69";
   };
 
   # perl is used for testing go vet
