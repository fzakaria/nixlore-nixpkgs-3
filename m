From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skaffold: 0.30.0 -> 0.33.0
Date: Tue, 09 Jul 2019 11:49:11 +0000
Message-ID: <64501.patch.148d6315e7c9@nixpkgs.nixlore.dev>
In-Reply-To: <64501@nixpkgs.nixlore.dev>
References: <64501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64501/commits/148d6315e7c9cc5414eed4341a269c9ba8c3fcb7
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GoogleContainerTools/skaffold/releases/tag/v0.33.0
https://github.com/GoogleContainerTools/skaffold/releases/tag/v0.32.0
https://github.com/GoogleContainerTools/skaffold/releases/tag/v0.31.0
---
 pkgs/development/tools/skaffold/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/skaffold/default.nix b/pkgs/development/tools/skaffold/default.nix
index d5a6f3915f2e..b701a545c587 100644
--- a/pkgs/development/tools/skaffold/default.nix
+++ b/pkgs/development/tools/skaffold/default.nix
@@ -2,9 +2,9 @@
 
 buildGoPackage rec {
   name = "skaffold-${version}";
-  version = "0.30.0";
-  # rev is the 0.30.0 commit, mainly for skaffold version command output
-  rev = "fe31429012110e6fd70f97971288bd266ba95bed";
+  version = "0.33.0";
+  # rev is the 0.33.0 commit, mainly for skaffold version command output
+  rev = "68fe5670b38a19cc5f689040ad2088c5bdeea779";
 
   goPackagePath = "github.com/GoogleContainerTools/skaffold";
   subPackages = ["cmd/skaffold"];
@@ -20,7 +20,7 @@ buildGoPackage rec {
     owner = "GoogleContainerTools";
     repo = "skaffold";
     rev = "v${version}";
-    sha256 = "1vh7vlz14gfjpxf2wy1pybw5x55mw34j6isyy5zl0rsbs9mf6ci1";
+    sha256 = "1r7r0i7x2qbi94fqaxzvllvcrfh0sh9z6qm7h23gcmh9hsyniddn";
   };
 
   meta = {
