From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: update from 3.1.0 to 3.1.2
Date: Fri, 31 Oct 2014 14:51:43 +0000
Message-ID: <4754.patch.ce5275b72b9a@nixpkgs.nixlore.dev>
In-Reply-To: <4754@nixpkgs.nixlore.dev>
References: <4754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4754/commits/ce5275b72b9a41cfc0afbc517d24d50a347e7fc0
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index edba65146a66..ec266ea368e1 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -6,7 +6,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "R-3.1.0";
+  name = "R-3.1.2";
 
   src = fetchurl {
     url = "http://cran.r-project.org/src/base/R-3/${name}.tar.gz";
