From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skaffold: 0.30.0 -> 0.34.1
Date: Fri, 05 Jul 2019 11:53:35 +0000
Message-ID: <64341.patch.9941cc3129c1@nixpkgs.nixlore.dev>
In-Reply-To: <64341@nixpkgs.nixlore.dev>
References: <64341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64341/commits/9941cc3129c1294182de98ae8dbba180f7721b2e
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/development/tools/skaffold/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/skaffold/default.nix b/pkgs/development/tools/skaffold/default.nix
index d5a6f3915f2e..f69c10a7f437 100644
--- a/pkgs/development/tools/skaffold/default.nix
+++ b/pkgs/development/tools/skaffold/default.nix
@@ -1,10 +1,10 @@
 { lib, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  name = "skaffold-${version}";
-  version = "0.30.0";
-  # rev is the 0.30.0 commit, mainly for skaffold version command output
-  rev = "fe31429012110e6fd70f97971288bd266ba95bed";
+  pname = "skaffold";
+  version = "0.34.1";
+  # rev is the 0.34.1 commit, mainly for skaffold version command output
+  rev = "a1efe8cc46e7584ad71c2f140cbfb94c1b4d82ff";
 
   goPackagePath = "github.com/GoogleContainerTools/skaffold";
   subPackages = ["cmd/skaffold"];
@@ -20,7 +20,7 @@ buildGoPackage rec {
     owner = "GoogleContainerTools";
     repo = "skaffold";
     rev = "v${version}";
-    sha256 = "1vh7vlz14gfjpxf2wy1pybw5x55mw34j6isyy5zl0rsbs9mf6ci1";
+    sha256 = "1qcl0nn8rh3a23y3rg8zarzkq5m0gxrrgy5jbspwzs63rgapifiy";
   };
 
   meta = {
