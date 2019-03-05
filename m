From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skaffold: 0.21.1 -> 0.24.0
Date: Tue, 05 Mar 2019 17:56:47 +0000
Message-ID: <56900.patch.32bf692d0ab1@nixpkgs.nixlore.dev>
In-Reply-To: <56900@nixpkgs.nixlore.dev>
References: <56900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56900/commits/32bf692d0ab182b818e1eeb8c1a91001a5a4e615
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/development/tools/skaffold/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/skaffold/default.nix b/pkgs/development/tools/skaffold/default.nix
index 2e9093bfae6c..b7f8da657644 100644
--- a/pkgs/development/tools/skaffold/default.nix
+++ b/pkgs/development/tools/skaffold/default.nix
@@ -2,9 +2,9 @@
 
 buildGoPackage rec {
   name = "skaffold-${version}";
-  version = "0.21.1";
-  # rev is the 0.21.1 commit, mainly for skaffold version command output
-  rev = "a73671cb547a80d3437f78d046bc500269673ea3";
+  version = "0.24.0";
+  # rev is the 0.24.0 commit, mainly for skaffold version command output
+  rev = "6a829c4b29e3a102b0b14c4584cd174f780402e9";
 
   goPackagePath = "github.com/GoogleContainerTools/skaffold";
   subPackages = ["cmd/skaffold"];
@@ -20,7 +20,7 @@ buildGoPackage rec {
     owner = "GoogleContainerTools";
     repo = "skaffold";
     rev = "v${version}";
-    sha256 = "0n4gqri4rmah1brckj9d4vidm6faabvwfy5smhpl3f6flyv3slsy";
+    sha256 = "0i1gafyi8wlnfpmkivxarvh2kiickz105cdmpjkxya54rhl4c7i7";
   };
 
   meta = {
