From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] gotools: 2019-02-11 -> 2019-03-05
Date: Fri, 08 Mar 2019 17:43:52 +0000
Message-ID: <57080.patch.1a4cccd561ed@nixpkgs.nixlore.dev>
In-Reply-To: <57080@nixpkgs.nixlore.dev>
References: <57080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57080/commits/1a4cccd561edb95851ddbca05aa60b27dc6fcc61
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gotools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
index a91a09b49b8f..6740f07846de 100644
--- a/pkgs/development/tools/gotools/default.nix
+++ b/pkgs/development/tools/gotools/default.nix
@@ -2,8 +2,8 @@
 
 buildGoPackage rec {
   name = "gotools-unstable-${version}";
-  version = "2019-02-11";
-  rev = "44bee7e801e4a70b5fc9a91ff23830ab4df55d5e";
+  version = "2019-03-05";
+  rev = "00c44ba9c14f88ffdd4fb5bfae57fe8dd6d6afb1";
 
   goPackagePath = "golang.org/x/tools";
   goPackageAliases = [ "code.google.com/p/go.tools" ];
@@ -11,7 +11,7 @@ buildGoPackage rec {
   src = fetchgit {
     inherit rev;
     url = "https://go.googlesource.com/tools";
-    sha256 = "1y0k6a6vphd01l2mzdm14aqax4qyslgcbyzl6zkbilj55hfp97y4";
+    sha256 = "04rpdi52j26szx5kiyfmwad1sg7lfplxrkbwkr3b1kfafh1whgw5";
   };
 
   goDeps = ./deps.nix;
