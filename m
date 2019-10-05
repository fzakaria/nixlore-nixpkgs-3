From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sage: 9.0.beta3 -> 9.0.beta4
Date: Sat, 05 Oct 2019 16:12:11 +0000
Message-ID: <70474.patch.06b6fb573d40@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474/commits/06b6fb573d406a573f7bec5cb68ff5723eabc30d
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sage-src.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index 7aaee25f51f3..420c4a246423 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -10,14 +10,14 @@
 # all get the same sources with the same patches applied.
 
 stdenv.mkDerivation rec {
-  version = "9.0.beta3";
+  version = "9.0.beta4";
   pname = "sage-src";
 
   src = fetchFromGitHub {
     owner = "sagemath";
     repo = "sage";
     rev = version;
-    sha256 = "1zzvshbnfqyhr0005wrlrbk7369fvphx6f56805lh0z3xv7dqmsb";
+    sha256 = "135xif40mw2whxpkyddvxz8rpz4ksi4lp47wyjl9zq9s9s78f75j";
   };
 
   # Patches needed because of particularities of nix or the way this is packaged.
